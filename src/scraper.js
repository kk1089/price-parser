const axios = require('axios');
const cheerio = require('cheerio');
const ExcelJS = require('exceljs');

async function parseWebsite(params) {
    try {
        const response = await axios.get('http://books.toscrape.com/', {
            headers: {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
                'Accept': 'text/html',
                'Accept-Language': 'ru-RU,ru;q=0.9'
            },
            timeout: 10000
        }); 

        const $ = cheerio.load(response.data);

        console.log('Title:', $('title').text());

        const books = [];

        $('.product_pod').each((index, element) => {
         if (index < 10) {
            const book = {
                Номер: index + 1,
                Название: $(element).find('h3 a').attr('title'),
                Цена: $(element).find('.price_color').text(),
                Рейтинг: $(element).find('.star-rating').attr('class').split(' ')[1],
                Наличие: $(element).find('instock').text().trim() || 'В наличии',

            };

            books.push(book);

            console.log(`${book.Номер}. ${book.Название} - ${book.Цена} (${book.Рейтинг} star)`);
         }
        });

         await createExcelFile(books);

    } catch (error) {
        console.error('ERROR:', error.message)
    }
}

async function createExcelFile(books) {
    console.log('создаю execel файл...');

    const workbook = new ExcelJS.workbook();

    const worksheet = workbook.addWorksheet('Книги');

    worksheet.columns = [
        {header: '№', width: 5 },
        {header: 'Название', width: 40},
        {header: 'Цена' , width: 10},
        {header: 'Рейтинг', width: 10}
    ];

    books.foreach(book => {
        worksheet.addRow([book.Номер, book.Название, book.Цена, book.Рейтинг]);
    });

    
}

parseWebsite();

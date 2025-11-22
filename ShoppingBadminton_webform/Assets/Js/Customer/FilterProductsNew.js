//lọc các sản phẩm mơi ở trang home
function removeVietnameseTones(str) {
    const vietnameseMap = {
        'a': 'áàạảãâấầậẩẫăắằặẳẵ',
        'e': 'éèẹẻẽêếềệểễ',
        'i': 'íìịỉĩ',
        'o': 'óòọỏõôốồộổỗơớờợởỡ',
        'u': 'úùụủũưứừựửữ',
        'y': 'ýỳỵỷỹ',
        'd': 'đ',
        'A': 'ÁÀẠẢÃÂẤẦẬẨẪĂẮẰẶẲẴ',
        'E': 'ÉÈẸẺẼÊẾỀỆỂỄ',
        'I': 'ÍÌỊỈĨ',
        'O': 'ÓÒỌỎÕÔỐỒỘỔỖƠỚỜỢỞỠ',
        'U': 'ÚÙỤỦŨƯỨỪỰỬỮ',
        'Y': 'ÝỲỴỶỸ',
        'D': 'Đ'
    };

    // Thay thế các ký tự có dấu thành không dấu
    Object.keys(vietnameseMap).forEach(key => {
        const regex = new RegExp(`[${vietnameseMap[key]}]`, 'g');
        str = str.replace(regex, key);
    });

    return str.toLowerCase(); // Chuyển thành chữ thường
}


console.log(convertedText); // Kết quả: vot cau long yonex

function filterProducts(type) {
    const allProducts = document.querySelectorAll('.product-item');

    console.log("Filtering by type:", type); // Ghi ra loại sản phẩm đang lọc

    allProducts.forEach(product => {
        const title = removeVietnameseTones(product.querySelector('.product-title').innerText.toLowerCase());
        console.log("Product title:", title); // Ghi ra tên sản phẩm

        if (type === 'all') {
            product.style.display = 'block';
            console.log("Product titleAAAAAAA:", title); 
        } else if (title.includes(type.toLowerCase())) {
            product.style.display = 'block';
            console.log("Product titleZZZZZZZZ:", title); 
        } else {
            product.style.display = 'none';
            console.log("Product titleDDDDDD:", title); 
        }
    });
}
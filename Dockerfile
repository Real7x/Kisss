FROM php:8.2-apache

# ลง library พื้นฐานที่ gd, zip และ pgsql extension ต้องใช้ตอน compile
RUN apt-get update && apt-get install -y \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libzip-dev \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# ตั้งค่า gd ให้รองรับ jpeg/freetype ก่อน install
RUN docker-php-ext-configure gd --with-freetype --with-jpeg

# ลง extension ที่ it_support ต้องใช้
# - pdo_mysql: สำหรับต่อ MySQL ผ่าน PDO
# - pdo_pgsql: สำหรับต่อ PostgreSQL (เช่น Neon Postgres บน Vercel)
# - gd: สำหรับ resize รูปตอน upload
# - zip: สำหรับ export Excel (.xlsx) ผ่าน PhpSpreadsheet
RUN docker-php-ext-install pdo_mysql pdo_pgsql gd zip

# เปิด mod_rewrite เผื่อใช้ .htaccess (redirect, clean URL)
# และตั้ง ServerName ป้องกัน warning AH00558 ใน Apache logs
RUN a2enmod rewrite \
    && echo "ServerName localhost" >> /etc/apache2/apache2.conf

# ตั้ง working directory ให้ตรงกับที่ Apache จะ serve
WORKDIR /var/www/html

# คัดลอกไฟล์โปรเจกต์เข้าสู่ container image (จำเป็นสำหรับ deploy บน Vercel/Cloud)
COPY . /var/www/html

# ให้ Apache (www-data) มีสิทธิ์อ่าน/เขียนโฟลเดอร์ uploads
RUN mkdir -p /var/www/html/uploads/tickets /var/www/html/uploads/updates \
    && chown -R www-data:www-data /var/www/html/uploads \
    && chmod -R 755 /var/www/html/uploads
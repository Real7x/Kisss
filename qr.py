import qrcode


data = "https://itsupport68.wuaze.com/auth/login.php"

img = qrcode.make(data)
img.save("myqrcode.png")

print("สร้าง QR Code เสร็จแล้ว!")
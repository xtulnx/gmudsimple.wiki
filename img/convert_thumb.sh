#!/bin/sh


FONT=/usr/share/fonts/truetype/droid/DroidSansFallbackFull.ttf

[ $3 ] && FONT="$3"

# url: http://www.ibm.com/developerworks/cn/linux/l-graf/index.html

usage() {
		echo  "Usage: $0 [file] [text-watemark] [font] ";
		exit 1;
}

listImg() {
		for img in `ls $1` 
		do 
				echo $img
		done
}

convert_1() {
# -resize 缩放大小,不失真,要不按照比例缩放必须加个“!”,eg convert -resize 240x320！ *   
# -sample 缩放大小，如 32x32 或 50%x50%
# -rotate 90 顺时针旋转90度
# -font helvetica -fill white -pointsize 36 -draw 'text 10,50 "Floriade 2002, Canberra, Australia"' 使用字体 helvetica 白色 36号 位于10,50 绘制文本
# -charcoal 2 炭笔效果模拟出该图像的素描画
# -colorize 4 着色
# -implode 4 内爆（Implode）
# -solarize 42 曝光
# -spread 5 发散
#-gravity center \( -fill "rgb(0,0,0)" -annotate 0x0+4+4 "$2" -blur 0x2 \) \

# 阴影效果- 指定阴影颜色（rgb(0,0,255)）、阴影模糊半径x模糊标准差+纵向阴影宽度+横向阴影宽度（80x10+40+40，注：可使用-号改变阴影的出现方向）。生成图片应该设定为png格式，否则可能无法达到预期效果。
#  ( +clone -background "rgb(0,0,255)" -shadow 80x10+40+40 ) +swap -background none -layers merge +repage 

# 边缘模糊效果- 指定模糊程度（1,50）
#  -alpha set -virtual-pixel transparent -channel A -morphology distance euclidean:1,50! 

# 岩石褶皱效果- 指定岩石锐化程度（0x2）。
# convert granite: -sharpen 0x2 -normalize granite.png
# composite granite.png bee.png -tile -compose over granite2.png
# composite bee.png granite2.png -compose hardlight new.png

# 圆角模糊效果-	指定圆角半径（20）、模糊程度（80%）。注：模糊程度范围为50%-100%。
#  -alpha set -virtual-pixel transparent -channel A -blur 0x20 -level 50%,80% +channel

# 边缘腐蚀效果- 指定边缘腐蚀程度（20,1）
#  ( +clone -alpha extract -virtual-pixel black -spread 20 -blur 0x3 -threshold 50% -spread 1 -blur 0x.7 ) -alpha off -compose copy_opacity -composite

# 图片切圆角- 指定圆角半径（15）。如需修改半径，将命令中的15全部替换
#  ( +clone -alpha extract -draw "fill black polygon 0,0 0,15 15,0 fill white circle 15,15 15,0" ( +clone -flip ) -compose multiply -composite ( +clone -flop ) -compose multiply -composite ) -alpha off -compose copyopacity -composite 

# 旋转相片效果- 指定文字区域位置（north上、south下）、区域颜色（rgb(255,255,255)）、字体、文字尺寸、文字颜色、边条宽度（50）、文字旋转坐标和内容、相片边框颜色（通常与文字区域颜色相同）、宽度（6）、阴影颜色（rgb(0,0,0)）、阴影模糊半径x模糊标准差+纵向阴影宽度+横向阴影宽度（60x10+8+8）、相片旋转角度（6）。
#  ( -gravity south -background "rgb(255,255,255)" -font Forte -pointsize 40 -fill "rgb(0,0,0)" -splice x50 -annotate 0x0+0+0 "189works" ) -bordercolor "rgb(255,255,255)" -border 6 ( +clone -background "rgb(0,0,0)" -shadow 60x10+8+8 ) +swap -background none -layers merge -rotate 6 +repage


convert $1 \
		-resize 640x640\> \
		-alpha set -virtual-pixel transparent -channel A -blur 0x10 -level 80%,90% +channel \
		 \( +clone -alpha extract -virtual-pixel black -spread 5 -blur 0x1 -threshold 60% -spread 4 -blur 0x.6 \) -alpha off -compose copy_opacity -composite \
		\( +clone -background "rgb(49,85,55)" -shadow 80x2+4+4 \) -background none -alpha set -virtual-pixel transparent -geometry +2+2 -compose dst_over -composite -flatten \
		\
		-font ${FONT} -pointsize 20 \
		-size 100x \
		-fill "rgb(80,164,22)" -strokewidth 0.0 -stroke none -draw 'text 10,320 "'"$2"'"' \
		-fill "rgb(180,14,22)" -draw 'text 8,319 "'"$2"'"' \
		\
		thumb_$1

}


convert_2() {
	convert \
		-alpha set -virtual-pixel transparent -channel A -blur 0x10 -level 50%,80% +channel \
		-resize 480x480 \
		$1 thumb_$1

	# @"t.txt" 使用t.txt的文本内容 
	mogrify -font ${FONT} -pointsize 28 \
			-fill black -weight bolder \
			-gravity southeast \
			\( -fill "rgb(0,0,0)" -annotate 0x0+4+4 "$2" -blur 0x4 \) \
			-annotate +20+20 "$2" \
		   	thumb_$1
}

[ $# -eq 0 ] && usage

convert_1 $1 "$2"


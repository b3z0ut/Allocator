a.out : myalloc.c
	gcc -g myalloc.c



# #Directories
# src = ./src
# build = ./build
# bin = $(build)/bin
# objects = $(build)/objects

# #Compiler
# cc =avr-gcc

# #Hex converter
# etoh = avr-objcopy
# etohFlags = -O ihex -R .eeprom 

# #target file
# target = a

# #Building	
# ##To Hex
# $(target).hex : $(bin)/$(target)
# 	$(etoh) $(etohFlags) $^ $@

# ##Linker
# $(bin)/$(target) : $(patsubst $(src)/%.c, $(objects)/%.o, $(wildcard $(src)/*.c))
# 	$(cc) -Os -Wall -mmcu=atmega328p -DF_CPU=16000000UL $^ -o $@

# ##Compiler
# $(objects)/%.o: $(src)/%.c
# 	$(cc) -Wall -Os -mmcu=atmega328p -DF_CPU=16000000UL -c $^ -o $@ -I headers


# #helpers
# .PHONY: clean upload check asm size symbolFile #suppose u make file named clean to clear confusion .phony used
# clean:
# 	@rm build/bin/* build/objects/* *.hex *.s symbolFile 
# upload:
# 	avrdude -v -V -p atmega328p -c arduino -P /dev/ttyUSB0  -b 115200 -D -U flash:w:"./$(target).hex":i
# check:
# 	@cppcheck --quiet --enable=all --error-exitcode=1 --inline-suppr -I headers src/ 
# asm:
# 	@avr-gcc -S -fverbose-asm -Os -mmcu=atmega328p $(src)/$(target).c -o $(target).s
# 	@code $(target).s
# size: $(bin)/$(target)
# 	@avr-size $^ --mcu=atmega328p
# symbolFile: $(bin)/$(target)
# 	@readelf -s $^ | sort -n -k3 > symbolFile && code symbolFile 


# # %.x => invoke build for each file that has suffix .x (compiling)
# # *.x => brings all list of files with suffix .x (linking)
# # @ prefix doesn't show the output
# # $@ is the target
# # $^ is the sources
# # the first file in make file is the one built with plain "make"
# # to make certain file invoke "make file"
# # .hex call .elf then .elf call to make .o so you cant call .o with files .o and you didn't build it yet so you need
# ##to substitute from the src folder.
# #patter substitution patsubst(pattern in text, substitution, white space seprated text to be substituted)
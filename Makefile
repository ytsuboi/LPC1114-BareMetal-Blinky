FILENAME = main
LINKER_SCRIPT = lpc1114.ld

GCC		= arm-none-eabi-gcc
LD		= arm-none-eabi-ld
OBJCP	= arm-none-eabi-objcopy
OPT		= -Wall -Os -std=c99 -specs=nosys.specs -DUSE_OLD_STYLE_DATA_BSS_INIT -mcpu=cortex-m0 -mthumb -Wl,-Map,output.map
DEF		= -DCORE_M0 -DENABLE_UNTESTED_CODE
LPCLIBS	= ../LPC11xx-LPCXpresso-CMSIS/CMSISv2p00_LPC11xx/
INC		= $(LPCLIBS)inc/

SRC  		= main.c
SRC		+= $(LPCLIBS)../Blinky/src/cr_startup_lpc11.c
SRC		+= $(LPCLIBS)src/core_cm0.c
SRC		+= $(LPCLIBS)src/system_LPC11xx.c

OBJS  	= $(SRC:.c=.o)

all: clean $(OBJS) $(FILENAME).elf $(FILENAME).bin

%.o: %.c
	$(GCC) -c $(OPT) -I$(INC) $(DEF) $< -o $@
	
%.elf: $(OBJS)
	$(GCC) $(OPT) $(LIBS) -T$(LINKER_SCRIPT) $(OBJS) -o $@

%bin: %elf
	$(OBJCP) -O binary -S $< $@

clean:
	rm -f $(OBJS)

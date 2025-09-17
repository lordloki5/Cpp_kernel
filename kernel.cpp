#include "terminal.h"

extern "C" void kmain()
{
    terminal_initialize();
    terminal_writestring("Hello, Kernel this side!\n");
}


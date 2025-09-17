ENTRY(start)

PHDRS
{
    text PT_LOAD;
}

SECTIONS
{
    . = 1M;

    .text :
    {
        *(.boot)
        *(.text)
    } :text

    .data :
    {
        *(.data)
    }

    .bss :
    {
        *(.bss)
    }
}
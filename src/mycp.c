#include <stdio.h>
#include "utils.h"

int main(int argc, char *argv[])
{
    FILE *src, *dst;
    char ch;

    if(argc != 3)
    {
        printf("Usage: ./mycp source destination\n");
        return 1;
    }

    src = fopen(argv[1], "r");

    if(src == NULL)
    {
        printf("Source file not found\n");
        return 1;
    }

    dst = fopen(argv[2], "w");

    while((ch = fgetc(src)) != EOF)
    {
        fputc(ch, dst);
    }

    fclose(src);
    fclose(dst);

    printf("File copied successfully\n");

    return 0;
}

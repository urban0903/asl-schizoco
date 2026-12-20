state("HotAsphalt")
{
    int loadandcomix:	0x9F8108;
    byte ilstart:		0xB6271A;
    float igtTime:		0xA55D3C, 0xA0;
    string32 screen:	0xA56388, 0x50, 0x1C, 0x0, 0x8, 0x0;
}

init
{

}

start
{
    return old.screen == "main" && current.screen == "trackSelect";
}

split
{
    if (old.ilstart == 1 && current.ilstart < 1) {
        return true;
    }
}

isLoading
{
    return current.loadandcomix != 1;
}

exit
{

}

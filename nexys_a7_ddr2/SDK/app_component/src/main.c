#include"xil_io.h"
#include"xil_printf.h"

int main(){
    u32 d;
    int ret;

    Xil_Out32(0x80000000,0x1234);
    d = Xil_In32(0x80000000);

    if( d == 0x1234 ){
        ret = 0;
        xil_printf("OK! OK!");
    }else{
        ret=1;
    }


    return ret;
}
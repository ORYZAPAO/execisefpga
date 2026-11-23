set(mig_7series_0_memory_0 "0x80000000;0x8000000")
set(dlmb_bram_if_cntlr_memory_0 "0x0;0x10000")
set(DDR dlmb_bram_if_cntlr_memory_0)
set(CODE dlmb_bram_if_cntlr_memory_0)
set(DATA dlmb_bram_if_cntlr_memory_0)
set(TOTAL_MEM_CONTROLLERS "mig_7series_0_memory_0;dlmb_bram_if_cntlr_memory_0")
set(MEMORY_SECTION "MEMORY
{
	mig_7series_0_memory_0 : ORIGIN = 0x80000000, LENGTH = 0x8000000
	dlmb_bram_if_cntlr_memory_0 : ORIGIN = 0x0, LENGTH = 0x10000
}")
set(STACK_SIZE 0x400)
set(HEAP_SIZE 0x800)

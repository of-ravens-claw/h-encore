/* koffsets.S -- kernel offsets
 *
 * Copyright (C) 2026 of-ravens-claw
 *
 * This software may be modified and distributed under the terms
 * of the MIT license.  See the LICENSE file for details.
 */

#ifndef FW
#error "You must define `FW` with the target firmware version!"
#endif

// NOTE: If dip switch 0xD9 is set, kernel stacks are 0x4000 bytes instead!
// Please clear this dip switch if you have it set! (this is unlikely, though.)
.equ KSTACK_SIZE,                                  0x1000

// TODO: Bump KSTACK_SYSMEM_OFFSET from 0x89C to 0x8A4 for 3.10 - 3.36?
// The current offset works, but it's different from the one being used on 3.50 and above.
// ...and I feel like it might be _less_ reliable.

#if   FW >= 310 && FW <= 315
// Kernel offsets
.equ KSTACK_DEVCTL_INDATA_OFFSET,                  0x700
.equ KSTACK_SYSMEM_OFFSET,                         0x89C
.equ SCE_SYSMEM_OFFSET,                            -0x117EB

// call
.equ SceSysmem_blx_r0,                             0x1FA8B
.equ SceSysmem_blx_r4_pop_r4_pc,                   0x19B59

// load
.equ SceSysmem_pop_pc,                             0x3B5
.equ SceSysmem_pop_r0_r1_r2_r3_r4_pc,              0x257F1
.equ SceSysmem_pop_r3_pc,                          0x1515
.equ SceSysmem_pop_r4_r5_r6_r7_r8_pc,              0xD67
.equ SceSysmem_ldr_r0_r0_blx_r3,                   0xCDDB

// store
.equ SceSysmem_str_r0_r4_pop_r4_pc,                0x1CE7

// move
.equ SceSysmem_mov_sp_r1_blx_r2,                   0x67

// arithmetic
.equ SceSysmem_add_r1_sp_c4_mov_r2_r8_blx_r3,      0x1D7A3
.equ SceSysmem_sub_r1_r1_r3_bx_lr,                 0x7AD

// functions
.equ SceSysmem_sceKernelGetMemBlockBase,           0x1E05
.equ SceSysmem_sceKernelAllocMemBlockForKernel,    0xA149
.equ SceSysmem_sceKernelRemapMemBlock,             0xA36D
.equ SceSysmem_sceKernelCopyFromUser,              0x7F2D
.equ SceSysmem_sceKernelDcacheCleanRangeForL1WBWA, 0x22C95

// misc
.equ SceSysmem_empty_string,                       0x19
// This may work on 3.20 as well, but I don't have a dump to make sure.
#elif FW == 318
// Kernel offsets
.equ KSTACK_DEVCTL_INDATA_OFFSET,                  0x700
.equ KSTACK_SYSMEM_OFFSET,                         0x89C
.equ SCE_SYSMEM_OFFSET,                            -0x117EB

// call
.equ SceSysmem_blx_r0,                             0x1FA8B
.equ SceSysmem_blx_r4_pop_r4_pc,                   0x19B59

// load
.equ SceSysmem_pop_pc,                             0x3B5
.equ SceSysmem_pop_r0_r1_r2_r3_r4_pc,              0x25821
.equ SceSysmem_pop_r3_pc,                          0x1515
.equ SceSysmem_pop_r4_r5_r6_r7_r8_pc,              0xD67
.equ SceSysmem_ldr_r0_r0_blx_r3,                   0xCDDB

// store
.equ SceSysmem_str_r0_r4_pop_r4_pc,                0x1CE7

// move
.equ SceSysmem_mov_sp_r1_blx_r2,                   0x67

// arithmetic
.equ SceSysmem_add_r1_sp_c4_mov_r2_r8_blx_r3,      0x1D7A3
.equ SceSysmem_sub_r1_r1_r3_bx_lr,                 0x7AD

// functions
.equ SceSysmem_sceKernelGetMemBlockBase,           0x1E05
.equ SceSysmem_sceKernelAllocMemBlockForKernel,    0xA149
.equ SceSysmem_sceKernelRemapMemBlock,             0xA36D
.equ SceSysmem_sceKernelCopyFromUser,              0x7F2D
.equ SceSysmem_sceKernelDcacheCleanRangeForL1WBWA, 0x22CC1

// misc
.equ SceSysmem_empty_string,                       0x19
#elif FW >= 330 && FW <= 336 /* 3.30 and 3.35-3.36 are different modules, but the offsets are the same. */
// Kernel offsets
.equ KSTACK_DEVCTL_INDATA_OFFSET,                  0x700
.equ KSTACK_SYSMEM_OFFSET,                         0x89C
.equ SCE_SYSMEM_OFFSET,                            -0x11383

// call
.equ SceSysmem_blx_r0,                             0x1F623
.equ SceSysmem_blx_r4_pop_r4_pc,                   0x196F1

// load
.equ SceSysmem_pop_pc,                             0x3B5
.equ SceSysmem_pop_r0_r1_r2_r3_r4_pc,              0x25401
.equ SceSysmem_pop_r3_pc,                          0x1515
.equ SceSysmem_pop_r4_r5_r6_r7_r8_pc,              0xD67
.equ SceSysmem_ldr_r0_r0_blx_r3,                   0xCDE7

// store
.equ SceSysmem_str_r0_r4_pop_r4_pc,                0x1CE7

// move
.equ SceSysmem_mov_sp_r1_blx_r2,                   0x67

// arithmetic
.equ SceSysmem_add_r1_sp_c4_mov_r2_r8_blx_r3,      0x1D33B
.equ SceSysmem_sub_r1_r1_r3_bx_lr,                 0x7AD

// functions
.equ SceSysmem_sceKernelGetMemBlockBase,           0x1E05
.equ SceSysmem_sceKernelAllocMemBlockForKernel,    0xA155
.equ SceSysmem_sceKernelRemapMemBlock,             0xA379
.equ SceSysmem_sceKernelCopyFromUser,              0x7F39
.equ SceSysmem_sceKernelDcacheCleanRangeForL1WBWA, 0x2289D

// misc
.equ SceSysmem_empty_string,                       0x19
#elif FW >= 350 && FW <= 352
// Kernel offsets
.equ KSTACK_DEVCTL_INDATA_OFFSET,                  0x6F8
.equ KSTACK_SYSMEM_OFFSET,                         0x89C
.equ SCE_SYSMEM_OFFSET,                            -0x3E67

// call
.equ SceSysmem_blx_r0,                             0x1FB3F
.equ SceSysmem_blx_r4_pop_r4_pc,                   0x19FB9

// load
.equ SceSysmem_pop_pc,                             0x347
.equ SceSysmem_pop_r0_r1_r2_r3_r4_pc,              0x258FD
.equ SceSysmem_pop_r3_pc,                          0x1605
.equ SceSysmem_pop_r3_r4_r5_r6_r7_pc,              0x102D
.equ SceSysmem_ldr_r0_r0_blx_r3,                   0xD51B

// store
.equ SceSysmem_str_r0_r4_pop_r4_pc,                0x163D

// move
.equ SceSysmem_mov_sp_r1_blx_r2,                   0x67

// arithmetic
.equ SceSysmem_add_r1_sp_bc_mov_r2_r6_blx_r3,      0x1D97D
.equ SceSysmem_sub_r1_r1_r3_bx_lr,                 0x86D

// functions
.equ SceSysmem_sceKernelGetMemBlockBase,           0x1F15
.equ SceSysmem_sceKernelAllocMemBlockForKernel,    0xA521
.equ SceSysmem_sceKernelRemapMemBlock,             0xA74D
.equ SceSysmem_sceKernelCopyFromUser,              0x825D
.equ SceSysmem_sceKernelDcacheCleanRangeForL1WBWA, 0x22FCD

// misc
.equ SceSysmem_empty_string,                       0x19
#elif FW >= 355 && FW <= 361
// Kernel offsets
.equ KSTACK_DEVCTL_INDATA_OFFSET,                  0x6F8
.equ KSTACK_SYSMEM_OFFSET,                         0x89C
.equ SCE_SYSMEM_OFFSET,                            -0x3E67

// call
.equ SceSysmem_blx_r0,                             0x1FB3F
.equ SceSysmem_blx_r4_pop_r4_pc,                   0x19FB9

// load
.equ SceSysmem_pop_pc,                             0x347
.equ SceSysmem_pop_r0_r1_r2_r3_r4_pc,              0x258FD
.equ SceSysmem_pop_r3_pc,                          0x1B4D
.equ SceSysmem_pop_r3_r4_r5_r6_r7_pc,              0x103F
.equ SceSysmem_ldr_r0_r0_blx_r3,                   0xD51B

// store
.equ SceSysmem_str_r0_r4_pop_r4_pc,                0x163D

// move
.equ SceSysmem_mov_sp_r1_blx_r2,                   0x67

// arithmetic
.equ SceSysmem_add_r1_sp_bc_mov_r2_r6_blx_r3,      0x1D97D
.equ SceSysmem_sub_r1_r1_r3_bx_lr,                 0x86D

// functions
.equ SceSysmem_sceKernelGetMemBlockBase,           0x1F15
.equ SceSysmem_sceKernelAllocMemBlockForKernel,    0xA521
.equ SceSysmem_sceKernelRemapMemBlock,             0xA74D
.equ SceSysmem_sceKernelCopyFromUser,              0x825D
.equ SceSysmem_sceKernelDcacheCleanRangeForL1WBWA, 0x22FCD

// misc
.equ SceSysmem_empty_string,                       0x19
#elif FW >= 363 && FW <= 374
// Kernel offsets
.equ KSTACK_DEVCTL_INDATA_OFFSET,                  0x6F8
.equ KSTACK_SYSMEM_OFFSET,                         0x89C
.equ SCE_SYSMEM_OFFSET,                            -0x1697

// call
.equ SceSysmem_blx_r0,                             0x1FB3F
.equ SceSysmem_blx_r4_pop_r4_pc,                   0x19FB9

// load
.equ SceSysmem_pop_pc,                             0x347
.equ SceSysmem_pop_r0_r1_r2_r3_r4_pc,              0x258BD
.equ SceSysmem_pop_r3_pc,                          0x1D8F
.equ SceSysmem_pop_r3_r4_r5_r6_r7_pc,              0xF59
.equ SceSysmem_ldr_r0_r0_blx_r3,                   0x11337

// store
.equ SceSysmem_str_r0_r4_pop_r4_pc,                0x4F71

// move
.equ SceSysmem_mov_sp_r1_blx_r2,                   0x67

// arithmetic
.equ SceSysmem_add_r1_sp_bc_mov_r2_r6_blx_r3,      0x1D97D
.equ SceSysmem_sub_r1_r1_r3_bx_lr,                 0x86D

// functions
.equ SceSysmem_sceKernelGetMemBlockBase,           0x5849
.equ SceSysmem_sceKernelAllocMemBlockForKernel,    0x7D3D
.equ SceSysmem_sceKernelRemapMemBlock,             0x7F69
.equ SceSysmem_sceKernelCopyFromUser,              0x6289
.equ SceSysmem_sceKernelDcacheCleanRangeForL1WBWA, 0x22FCD

// misc
.equ SceSysmem_empty_string,                       0x19
#endif

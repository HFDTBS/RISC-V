.section .text                  //声明后续代码属于 ??.text段??（代码段），这是存放可执行指令的默认内存区域。
.global GPIO_SET                //将 GPIO_SET声明为 ??全局符号??，使其对其他编译单元（文件）可见。
                                //这通常表示 GPIO_SET是一个可被外部调用的函数入口点。
.type GPIO_SET, @function       /*明确指定 GPIO_SET的符号类型为 ??函数??（@function），
                                帮助链接器和调试器正确识别其用途。*/

GPIO_SET:
    # 1. 使能GPIOC时钟 (RCC_APB2PCENR bit4)
    li a0, 0x40021018      # RCC_APB2PCENR地址
    lw a1, 0(a0)           # 读取当前值
    ori a1, a1, 0x00000010 # 设置bit4 (IOPCEN)
    sw a1, 0(a0)           # 写回寄存器

    # 2. 配置PC13为推挽输出 (50MHz)
    li a0, 0x40011004      # GPIOC_CFGHR地址
    lw a1, 0(a0)           # 读取当前值
    li a2, 0xFF0FFFFF      # PC13配置掩码 (清除23:20位)
    and a1, a1, a2
    li a2, 0x00300000      # 推挽输出模式 (0011 << 20)
    or a1, a1, a2
    sw a1, 0(a0)           # 写回配置

    # 3. 设置PC13输出高电平
    li a0, 0x40011010      # GPIOC_BSHR地址
    li a1, 0x00002000      # 设置BS13位 (1 << 13)
    sw a1, 0(a0)

    ret                    # 函数返回


.section .text            # 代码段
.globl add                # 声明全局符号，使函数可被外部调用
.type add, @function      # 指定符号类型为函数
add:
    add a0,a0,a1
    ret

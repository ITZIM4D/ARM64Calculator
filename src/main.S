.section __DATA,__data
    firstPrompt: .asciz "Would you like to add, subtract, multiply or divide"
    firstPromptLen = . - firstPrompt
    buffer1: .skip 64
    buffer2: .skip 64
    secondPrompt: .asciz "Enter the first number you would like to do the operation on: " 
    secondPromptLen = . - secondPrompt
    thirdPrompt: .asciz "Enter the second number you would like to do the operation on: "
    thirdPromptLen = . - thirdPrompt
    add: .asciz "add"
    addLen
    
.section __TEXT,__text
.global _main
.extern _scanf

_main: 
    // Ask user what operation to do
    mov x0, #1
    adrp x1, firstPrompt@PAGE
    add x1, x1, firstPrompt@PAGEOFF
    mov x2, firstPromptLen
    mov x16, #4
    svc #0

    // Take in string input from the user
    mov x0, #0
    adrp x1, buffer1@PAGE
    add x1, x1, buffer1@PAGEOFF
    mov x2, #64
    mov x16, #3
    svc #0

    // jump to operation 
      

    

    // Exit the program
    mov x0, #0
    mov x16, #1
    svc #0x80

_add: 
    // Prompt for first input
    mov x0, #1
    adrp x1, secondPrompt@PAGE
    add x1, x1, secondPrompt@PAGEOFF
    mov x2, secondPromptLen
    mov x16, #4
    svc #0

    // Take in integer input from the user
    mov x0, #0
    adrp x1, buffer1@PAGE
    add x1, x1, buffer1@PAGEOFF
    mov x2, #64
    mov x16, #3
    svc #0

    adrp x0, buffer1@PAGE
    add x0, x0, buffer1@PAGEOFF
    ldrb w1, [x0]    
    sub w1, w1, #'0'    

_subtract:

_multiply:

_divide:

_compStrings:

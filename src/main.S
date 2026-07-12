.section __DATA,__data
    firstPrompt: .asciz "Would you like to add, subtract, multiply or divide"
    promptlen = . - prompt
    buffer1: .skip 64
    buffer2: .skip 64
    secondPrompt: .asciz "Enter the first number you would like to do the operation on: " 
    secondPromptLen = . - secondPrompt
    thirdPrompt: .asciz "Enter the second number you would like to do the operation on: "
    thirdPromptLen = . - thirdPrompt
    
.section __TEXT,__text
.global _main
.extern _scanf

_main: 
    // Ask user what operation to do
    mov x0, #1
    adrp x1, prompt@PAGE
    add x1, x1, prompt@PAGEOFF
    mov x2, promptlen
    mov x16, #4
    svc #0

    // jump to operation 


    

    // Exit the program
    mov x0, #0
    mov x16, #1
    svc #0x80

_add: 
    // Prompt for first input

    // Take in integer input from the user
    mov x0, #0
    adrp x1, buffer@PAGE
    add x1, x1, buffer@PAGEOFF
    mov x2, #64
    mov x16, #3
    svc #0

    adrp x0, buffer@PAGE
    add x0, x0, buffer@PAGEOFF
    ldrb w1, [x0]    
    sub w1, w1, #'0'    

_subtract:

_multiply:

_divide:



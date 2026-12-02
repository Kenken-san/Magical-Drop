################# CSC258 Assembly Final Project ###################
# This file contains our implementation of Magical Drop.
#
# Student 1: Yidan Xu, 1011486250
# Student 2: Kentaro Taniguchi(1009816371)
#
# We assert that the code submitted here is entirely our own 
# creation, and will indicate otherwise when it is not.
#
######################## Bitmap Display Configuration ########################
# - Unit width in pixels:       8
# - Unit height in pixels:      8
# - Display width in pixels:    72
# - Display height in pixels:   192
# - Base Address for Display:   0x10008000 ($gp)
##############################################################################

    .data
    
keyboard_address :  .word 0xffff0000
bubble_grid : .space 392 # (7x14)x4(byte)
held_color : .word 0 # no current held color
held_count : .word 0 #no current bubble held
key_count : .word 0 # count for pushing
row_count: .word 0 #hard feature 8 
num_colors: .word 4 #hard feature 8
acceleration_count: .word 0
pause_start_time: .word 0
pause_pixels: .space 40 #covered by pause message
last_row_time:	.word 0 
row_interval:	.word 5000 #timer
game_over_message:
    .asciiz "\nGAME OVER! Click the Bitmap and press R to retry.\n"
difficulty_prompt:
    .asciiz "Select difficulty:\n1. Easy\n2. Medium\n3. Hard\nEnter 1, 2 or 3: "

.align 2

color_table: ###added colour variables
    .word 0x000000
    .word 0xff0000
    .word 0x00ff00
    .word 0x0000ff
    .word 0xffff00
    .word 0xff00ff  # new color: Magenta
    .word 0x00ffff  # new color: Cyan
##############################################################################
# Immutable Data
##############################################################################
# The address of the bitmap display. Don't forget to connect it!
ADDR_DSPL:
    .word 0x10008000
# The address of the keyboard. Don't forget to connect it!
ADDR_KBRD:
    .word 0xffff0000

##############################################################################
# Mutable Data

player_col:
    .word 4
    
player_movement:
    .word 0
##############################################################################

##############################################################################
# Code
##############################################################################
	.text
	.globl main

    # Run the game.
main:

    sw $zero, held_color
    sw $zero, held_count
    sw $zero, key_count
    sw $zero, row_count
    sw $zero, acceleration_count
    sw $zero, last_row_time
    sw $zero, player_movement   #reset previous game state
    
    li $t0, 4
    sw $t0, player_col  #reset player
    sw$t0, num_colors   #reset num of colores
    
    lw $t0, ADDR_DSPL #reset bitmap
    li $t1, 216
    
    clear_display:
        sw   $zero, 0($t0)
        addi $t0, $t0, 4
        addi $t1, $t1, -1
        bne  $t1, $zero, clear_display

    li $v0, 4
    la $a0, difficulty_prompt
    syscall

    li $v0, 5
    syscall

    beq $v0, 1, difficulty_easy
    beq $v0, 2, difficulty_medium
    beq $v0, 3, difficulty_hard
    j main
    
    difficulty_easy:
        li $t0, 10000
        j set_difficulty
    
    difficulty_medium:
        li $t0, 5000
        j set_difficulty
    
    difficulty_hard:
        li $t0, 3000
    
    set_difficulty:
        sw $t0, row_interval
        # Initialize the game
        # Frame
        lw $t0, ADDR_DSPL # $ t0 = base address f o r d i s p l a y
        li $t1 , 0x00808080  # $ t1 = grey
    
    sw $t1 , 0( $t0 )  # paint the 1st unit white
    sw $t1 , 4( $t0 ) 
    sw $t1 , 8( $t0 )
    sw $t1 , 12( $t0 )
    sw $t1 , 16( $t0 )
    sw $t1 , 20( $t0 )
    sw $t1 , 24( $t0 )
    sw $t1 , 28( $t0 )
    sw $t1 , 32( $t0 )
    sw $t1 , 36( $t0 )
    sw $t1 , 68( $t0 )
    sw $t1 , 72( $t0 )
    sw $t1 , 104( $t0 )
    sw $t1 , 108( $t0 )
    sw $t1 , 140( $t0 )
    sw $t1 , 144( $t0 )
    sw $t1 , 176( $t0 )
    sw $t1 , 180( $t0 )
    sw $t1 , 212( $t0 )
    sw $t1 , 216( $t0 )
    sw $t1 , 248( $t0 )
    sw $t1 , 252( $t0 )
    sw $t1 , 284( $t0 )
    sw $t1 , 288( $t0 )
    sw $t1 , 320( $t0 )
    sw $t1 , 324( $t0 )
    sw $t1 , 356( $t0 )
    sw $t1 , 360( $t0 )
    sw $t1 , 392( $t0 )
    sw $t1 , 396( $t0 )
    sw $t1 , 428( $t0 )
    sw $t1 , 432( $t0 )
    sw $t1 , 464( $t0 )
    sw $t1 , 468( $t0 )
    sw $t1 , 500( $t0 )
    sw $t1 , 504( $t0 )
    sw $t1 , 536( $t0 )
    sw $t1 , 540( $t0 )
    sw $t1 , 544( $t0 )
    sw $t1 , 548( $t0 )
    sw $t1 , 552( $t0 )
    sw $t1 , 556( $t0 )
    sw $t1 , 560( $t0 )
    sw $t1 , 564( $t0 )
    sw $t1 , 568( $t0 )
    sw $t1 , 572( $t0 )
    
    
    # Four rows of randomly coloured bubbles
    li $t2 , 0xff0000 # $ t2 = red
    li $t3 , 0x00ff00 # $ t3 = green
    li $t4 , 0x0000ff # $ t4 = blue
    li $t5 , 0x00ffff00 # $ t5 = yellow
    
    # 7x14 grid
    la $s0, bubble_grid
    li $s1, 98
    
    clear_grid:
        sw $zero, 0($s0)
        addi $s0, $s0, 4
        addi $s1, $s1, -1
        bne  $s1, $zero, clear_grid
        
        la $s0, bubble_grid
    
    # 4x7 area
    li $t6 , 4
    li $t8 , 0
    
    reset_raw:
        li $t7 , 7
    
    #randomly color
    random_color:
        li $v0, 42
        li $a0, 0
        li $a1, 4
        syscall
        #save current grid
        addi $s1, $a0, 1
        sw   $s1, 0($s0) 
        addi $s0, $s0, 4 
        #assign color
        beq $a0,0, bubble_red
        beq $a0,1, bubble_green
        beq $a0,2, bubble_blue
        j bubble_yellow
    
    bubble_red:
        sw $t2, 40($t0)
        j bubble_done
    
    bubble_green:
        sw $t3, 40($t0)
        j bubble_done
        
    bubble_blue:
        sw $t4, 40($t0)
        j bubble_done
        
    bubble_yellow:
        sw $t5, 40($t0)
        j bubble_done

    bubble_done:
        addi $t0, $t0, 4
        addi $t7, $t7, -1
        bne $t7, $t8, random_color
        
        addi $t0, $t0, 8
        addi $t6, $t6, -1
        bne $t6, $t8, reset_raw
        
        #initializing timer
        li $v0, 30
        syscall
        sw $a0, last_row_time
    

game_loop:

    sw $zero, player_movement
    
    # 1a. Check if key has been 
    lw $t0 , keyboard_address # $ t0 = base address f o r keyboard
    lw $t9 , 0( $t0 ) # Load first word from keyboard
    beq $t9 , 1 , keyboard_input # If first word 1 , key i s pressed
    j update_game
    
    # 1b. Check which key has been pressed
    keyboard_input:  # A key i s pressed
        lw $t1 , 4( $t0 )  
        beq $t1 , 0x61 , move_left
        beq $t1 , 0x64 , move_right
        beq $t1 , 0x73 , grab_bubble
        beq $t1, 0x77, throw_bubble
        beq $t1 , 0x71 , respond_to_Q 
        beq $t1, 0x70, pause_game #p
        j update_game
        
    pause_game:
        li $v0, 30
        syscall
        sw $a0, pause_start_time #record starting time
        
        lw $t0, ADDR_DSPL
        addi $t0, $t0, 660 
        la $t1, pause_pixels
        li $t2, 5 
        li $t3, 0x00ffffff   # white pause message
        
    draw_pause_symbol:
        lw $t4, 0($t0)
        sw $t4, 0($t1)
        sw $t3, 0($t0)
        lw $t4, 8($t0)
        sw $t4, 4($t1)
        sw $t3, 8($t0)
        addi $t0, $t0, 36 
        addi $t1, $t1, 8 #saved position
        addi $t2, $t2, -1
        bne $t2, $zero, draw_pause_symbol 

    pause_wait:
        lw $t0, keyboard_address
        lw $t1, 0($t0)
        beq $t1, $zero, pause_wait
        lw $t2, 4($t0)
        beq $t2, 0x70, resume_game
        beq $t2, 0x71, respond_to_Q 
        j pause_wait

    resume_game:
        li $v0, 30
        syscall
        lw $t0, pause_start_time
        subu $t1, $a0, $t0 #count paused time
        lw $t2, last_row_time
        addu $t2, $t2, $t1
        sw $t2, last_row_time #delete paused time
        lw $t0, ADDR_DSPL
        addi $t0, $t0, 660
        la $t1, pause_pixels
        li $t2, 5 #recover image
        
    restore_pause_pixels:
        lw $t3, 0($t1)
        sw $t3, 0($t0)
        lw $t3, 4($t1)
        sw $t3, 8($t0)
        addi $t0, $t0, 36
        addi $t1, $t1, 8
        addi $t2, $t2, -1
        bne $t2, $zero, restore_pause_pixels

        j game_loop


    move_left:
        li $t2, -1
        sw $t2, player_movement
        lw   $t6, key_count
        addi $t6, $t6, 1
        sw   $t6, key_count
        j update_game ###edited order 
    
    move_right:
        li $t2, 1
        sw $t2, player_movement
        lw   $t6, key_count
        addi $t6, $t6, 1
        sw   $t6, key_count
        j update_game   ###edited order
          
    grab_bubble:
        lw $t0, player_col # grab from player'col
        addi $t0, $t0, -1
        la $t1, bubble_grid # 0-6, 7 col intotal
        li $t2, 13  #0-13, 14 rows
        li $t3, 7
        mul  $t4, $t2, $t3  # position_which_row = #col *7
        add  $t4, $t4, $t0  # Precise coordinates
        sll  $t4, $t4, 2 # byte
        add $t1, $t1, $t4 
        lw   $t6, key_count
        addi $t6, $t6, 1
        sw   $t6, key_count
        
    find_bubble:
        lw $t5, 0($t1)
        bne $t5, $zero, found_bubble
        
        addi $t1, $t1, -28       
        addi $t2, $t2, -1
        bgez $t2, find_bubble   # loop until checked all 

        j update_game            
        
    found_bubble:
    # check whether holding
    lw   $t6, held_count
    beq  $t6, $zero, start_grab

    # if, only grab same color
    lw   $t6, held_color
    bne  $t5, $t6, update_game

start_grab:
    sw   $t5, held_color    # grabed color
    
    li $v0, 31
    li $a0, 60
    li $a1, 100
    li $a2, 0
    li $a3, 100
    syscall  #sound effect for grabbing

grab_same_color:
    sw   $zero, 0($t1)      # remove current bubble from grid

    lw   $t6, held_count
    addi $t6, $t6, 1
    sw   $t6, held_count    # record count

    # remove the bubble from screen
    addi $t6, $t2, 1  
    li   $t7, 9
    mul  $t6, $t6, $t7
    addi $t7, $t0, 1 
    add  $t6, $t6, $t7
    sll  $t6, $t6, 2 #find the position

    lw   $t7, ADDR_DSPL
    add  $t7, $t7, $t6
    sw   $zero, 0($t7)
    
    # check the upper
    addi $t2, $t2, -1
    blt  $t2, 0, update_game

    addi $t1, $t1, -28
    lw   $t6, 0($t1)
    beq  $t6, $t5, grab_same_color

    j update_game
    
    # 3b
    throw_bubble:
        lw $t0, held_count
        beq $t0, $zero, update_game
    
        lw $t1, held_color
        lw $t2, player_col
        addi $t2, $t2, -1
    
        la $t3, bubble_grid
        li $t4, 13
        
    find_throw_position:
        bltz $t4, empty_throw_column

        mul $t5, $t4, 7
        add $t5, $t5, $t2
        sll $t5, $t5, 2
        add $t5, $t3, $t5
    
        lw $t6, 0($t5)
        bne $t6, $zero, found_throw_position
    
        addi $t4, $t4, -1
        j find_throw_position
        
    found_throw_position:
        addi $t4, $t4, 1
        addi $t5, $t5, 28
        j place_bubble
    
    empty_throw_column:
        li $t4, 0
        sll $t5, $t2, 2
        add $t5, $t3, $t5
        j place_bubble
    
    place_bubble:
        add $t7, $t4, $t0
        bgt $t7, 13, update_game
    ###place the bubble    
    throw_loop:
        sw $t1, 0($t5)
    
        addi $t5, $t5, 28
        addi $t0, $t0, -1
    
        bgtz $t0, throw_loop
        
        li $v0, 31
        li $a0, 72
        li $a1, 100
        li $a2, 0
        li $a3, 100
        syscall #sound effect for throwing balls
        
        sw   $zero, held_count
        sw   $zero, held_color
        
         lw   $t6, key_count
        addi $t6, $t6, 1
        sw   $t6, key_count
        
        jal check_matches
        jal apply_gravity 
        j update_game
    # Checks for three or more vertically consecutive bubble
    check_matches:
        la $t0, bubble_grid
        lw $t1, player_col
        addi $t1, $t1, -1
    #initializes the row index for vertical matching
    match_col_loop:
        li $t2, 0
        
    match_row_loop:
        mul $t3, $t2, 7
        add $t3, $t3, $t1
        sll $t3, $t3, 2
        add $t3, $t0, $t3
    
        lw  $t4, 0($t3)
        beq $t4, $zero, next_match_row

        lw  $t5, 28($t3) #get second bottom
        lw  $t6, 56($t3) #get third bottom
    
        bne $t4, $t5, next_match_row #compare
        bne $t4, $t6, next_match_row
        
        beq $t4, 5, clear_purple_column #check for purple
        
        li $v0, 31
        li $a0, 84
        li $a1, 250
        li $a2, 9
        li $a3, 110
        syscall #soubd effect for mathing
        
        move $t7, $t3
        move $t8, $t2
    
    delete_match_loop:
        bge $t8, 14, next_match_row
    
        lw  $t9, 0($t7)
        bne $t9, $t4, next_match_row
    
        sw   $zero, 0($t7)
        addi $t7, $t7, 28
        addi $t8, $t8, 1
    
        j delete_match_loop
    
    #add current row by 1
    next_match_row:
        addi $t2, $t2, 1
        blt  $t2, 12, match_row_loop
    
        jr $ra
        
    clear_purple_column:
        sll  $t2, $t1, 2
        add  $t3, $t0, $t2
        li   $t4, 14  
        
    clear_purple_loop:
        sw   $zero, 0($t3)
        addi $t3, $t3, 28
        addi $t4, $t4, -1
        bne  $t4, $zero, clear_purple_loop
        
        jr $ra
    
    ###hard feature 3
    apply_gravity:
        la   $t0, bubble_grid
        lw   $t1, player_col
        addi $t1, $t1, -1
    
        sll  $t1, $t1, 2
        add  $t2, $t0, $t1
    
        move $t3, $t2
        li   $t4, 0
        
    gravity_row_loop:
        lw   $t5, 0($t2)
        beq  $t5, $zero, gravity_next_row
    
        beq  $t2, $t3, gravity_advance_write
    
        sw   $t5, 0($t3)
        sw   $zero, 0($t2)
    
    gravity_advance_write:
        addi $t3, $t3, 28
    
    gravity_next_row:
        addi $t2, $t2, 28
        addi $t4, $t4, 1
    
        blt  $t4, 13, gravity_row_loop
    
        jr $ra
    
    # 2a. Check for collisions
    update_game:
        lw $t3 ,player_col
        lw $t4 , player_movement
        add $t5 , $t3, $t4 # t5 -> target col [1,7]
        blt $t5, 1, failed_move
        bgt $t5, 7, failed_move
        j update_position
        
    failed_move:
        move $t5 , $t3
        
	# 2b. Update locations (capsules)
    update_position:
        sw $t5, player_col
        li   $v0, 30
        syscall
    
        lw   $t6, last_row_time
        subu $t7, $a0, $t6 #counting
    
        lw   $t8, row_interval
        bgeu $t7, $t8, advance_row 
    
        j Draw_the_screen
        
    ### need to modify    
    advance_row:
        sw  $zero, key_count # initialize counter
        
        li $v0, 30
        syscall
        sw $a0, last_row_time
        ###counting number of row
        lw   $t0, row_count
        addi $t0, $t0, 1
        sw   $t0, row_count
        
        lw $t2, acceleration_count
        addi $t2, $t2, 1 # counting pasted rows
        
        li $t3, 3
        bne $t2, $t3, save_count
        
        li $t2, 0
        lw $t4, row_interval
        addi $t4, $t4, -500
        
        li $t5, 2000
        bge $t4, $t5, save_row_interval
        move $t4, $t5
        
    save_row_interval:
        sw $t4, row_interval
        
    save_count:
        sw $t2, acceleration_count
        
    
        beq  $t0, 3, add_color_5
        beq  $t0, 6, add_color_6
        j    continue_advance_row
        
    add_color_5:
        li $t1, 5
        sw $t1, num_colors
        j continue_advance_row
    
    add_color_6:
        li $t1, 6
        sw $t1, num_colors
     
    continue_advance_row:
        la $t0, bubble_grid
        addi $t0, $t0, 336
        li $t1, 7
    
    check_losing_row: #Copy down existing bubbles
        lw $t2, 0($t0)
        bne $t2, $zero, game_over
        addi $t0, $t0, 4
        addi $t1, $t1, -1
        bne $t1, $zero, check_losing_row
        
        la   $t0, bubble_grid
        addi $t0, $t0, 360 
        li   $t1, 91 
        
    shift_bubbles:
        lw   $t2, 0($t0)
        sw   $t2, 28($t0)
        
        addi $t0, $t0, -4  
        addi $t1, $t1, -1
        bne  $t1, $zero, shift_bubbles
        la   $t0, bubble_grid
        li   $t1, 7
        li   $t3, 0 #start from 0
        
    new_top_row:
        li   $v0, 42
        li   $a0, 0
        lw $a1, num_colors ###changed for hard feature 8
        syscall
        ###
        addi $t4, $a0, 1 #potential color
        
        lw $t5, 28($t0)
        lw $t6, 56($t0) #check 2 bubbles
        
        #if same
        bne $t4, $t5, check_horizontal
        beq $t4, $t6, new_top_row
        
    check_horizontal:
        blt $t3, 2, save_new_bubble
        lw $t5, -4($t0)
        lw $t6, -8($t0)
        
        bne $t4, $t5, save_new_bubble
        beq $t4, $t6, new_top_row
        
    save_new_bubble:
        sw   $t4, 0($t0)

        addi $t0, $t0, 4  
        addi $t1, $t1, -1
        addi $t3, $t3, 1
        bne  $t1, $zero, new_top_row
        
        j Draw_the_screen
        
    game_over:
        lw $t0, ADDR_DSPL
        li $t1, 216
        
    game_over_clear:
        sw $zero, 0($t0) #all black
        addi $t0, $t0, 4
        addi $t1, $t1, -1
        bne $t1, $zero, game_over_clear
        
        lw $t0, ADDR_DSPL
        li $t1, 0x00ff0000  #red
        
        addi $t2, $t0, 76
        addi $t3, $t0, 100
        li   $t4, 7
        
    draw_game_over_x:
        sw $t1, 0($t2)
        sw $t1, 0($t3)
        addi $t2, $t2, 40
        addi $t3, $t3, 32
        addi $t4, $t4, -1
        bne $t4, $zero, draw_game_over_x
        
        li $t1, 0x00ffffff #white
        sw $t1, 416($t0)
        sw $t1, 456($t0)
        sw $t1, 472($t0)
        sw $t1, 476($t0)
        sw $t1, 480($t0)
        sw $t1, 484($t0)
        sw $t1, 488($t0)
        sw $t1, 492($t0)
        sw $t1, 496($t0)
        sw $t1, 528($t0)
        sw $t1, 560($t0)
        #->
        sw $t1, 624($t0)
        sw $t1, 628($t0)
        sw $t1, 632($t0)
        sw $t1, 660($t0)
        sw $t1, 668($t0)
        sw $t1, 696($t0)
        sw $t1, 700($t0)
        sw $t1, 704($t0)
        sw $t1, 732($t0)
        sw $t1, 736($t0)
        sw $t1, 768($t0)
        sw $t1, 776($t0)
        #R
        
    game_over_wait:
        lw $t0, keyboard_address
        lw $t1, 0($t0)
        beq $t1, $zero, game_over_wait  #wait for enter
        
        lw   $t2, 4($t0)
        beq  $t2, 0x72, main #r
        beq  $t2, 0x71, respond_to_Q #q
        
        j game_over_wait
    
    
    ###initialize   
    draw_grid:
        la $t0, bubble_grid
        lw $t1, ADDR_DSPL
        la $t2, color_table

        li $t3, 0

    draw_grid_row:
        li $t4, 0
    
    draw_grid_col:
        mul $t5, $t3, 7
        add $t5, $t5, $t4
        sll $t5, $t5, 2
        add $t5, $t0, $t5
        lw  $t6, 0($t5)
        
        sll $t5, $t6, 2
        add $t5, $t2, $t5
        lw  $t6, 0($t5)
        addi $t5, $t3, 1
        mul  $t5, $t5, 9
        add  $t5, $t5, $t4
        addi $t5, $t5, 1
        sll  $t5, $t5, 2
        add  $t5, $t1, $t5
        sw   $t6, 0($t5)
        addi $t4, $t4, 1
        blt  $t4, 7, draw_grid_col
    
        addi $t3, $t3, 1
        blt  $t3, 14, draw_grid_row
        jr $ra
        
	# 3. Draw the screen
	Draw_the_screen:
	   jal draw_grid

        lw $t0, ADDR_DSPL
        addi $t0, $t0, 508  #652 -> 508
        li $t7, 7
	   
    
    
	clear_player_row:
	   sw $zero, 0($t0)
	   addi $t0, $t0, 4 # updated position
	   addi $t7, $t7, -1
	   bne $t7, $zero, clear_player_row
	   
	   lw   $t0, ADDR_DSPL # new position
	   addi $t0, $t0, 504 #648 -> 504
	   lw   $t2, player_col 
	   sll   $t2, $t2, 2 # byte
	   add $t0, $t0, $t2
	   sw $t8, 0($t0)
	   
	   # player’s character in new position
        li   $t8, 0x00ffffff
        sw   $t8, 0($t0)
	   
	# 4. Sleep

    # 5. Go back to Step 1
    j game_loop
    
    respond_to_Q:
        li $v0, 10
        syscall
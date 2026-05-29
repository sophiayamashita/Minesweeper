`timescale 1ns / 1ps


module block_controller(
    input clk, //this clock must be a slow enough clock to view the changing positions of the objects
    input bright,
    input rst,
    input up, input down, input left, input right,
    input select, input flag,
    input [9:0] hCount, vCount,
    output reg [11:0] rgb,
    output reg [11:0] background
   );
wire block_fill00;
    wire block_fill01;
    wire block_fill02;
    wire block_fill03;
    wire block_fill04;
    wire block_fill05;
    wire block_fill06;
    wire block_fill07;
    wire block_fill08;
    wire block_fill09;
    wire block_fill10;
    wire block_fill11;
    wire block_fill12;
    wire block_fill13;
    wire block_fill14;
    wire block_fill15;
    wire block_fill16;
    wire block_fill17;
    wire block_fill18;
    wire block_fill19;
    wire block_fill20;
    wire block_fill21;
    wire block_fill22;
    wire block_fill23;
    wire block_fill24;
    wire block_fill25;
    wire block_fill26;
    wire block_fill27;
    wire block_fill28;
    wire block_fill29;
    wire block_fill30;
    wire block_fill31;
    wire block_fill32;
    wire block_fill33;
    wire block_fill34;
    wire block_fill35;
    wire block_fill36;
    wire block_fill37;
    wire block_fill38;
    wire block_fill39;
    wire block_fill40;
    wire block_fill41;
    wire block_fill42;
    wire block_fill43;
    wire block_fill44;
    wire block_fill45;
    wire block_fill46;
    wire block_fill47;
    wire block_fill48;
    wire block_fill49;
    wire block_fill50;
    wire block_fill51;
    wire block_fill52;
    wire block_fill53;
    wire block_fill54;
    wire block_fill55;
    wire block_fill56;
    wire block_fill57;
    wire block_fill58;
    wire block_fill59;
    wire block_fill60;
    wire block_fill61;
    wire block_fill62;
    wire block_fill63;
    wire block_fill64;
    wire block_fill65;
    wire block_fill66;
    wire block_fill67;
    wire block_fill68;
    wire block_fill69;
    wire block_fill70;
    wire block_fill71;
    wire block_fill72;
    wire block_fill73;
    wire block_fill74;
    wire block_fill75;
    wire block_fill76;
    wire block_fill77;
    wire block_fill78;
    wire block_fill79;
    wire block_fill80;
    wire block_fill81;
    wire block_fill82;
    wire block_fill83;
    wire block_fill84;
    wire block_fill85;
    wire block_fill86;
    wire block_fill87;
    wire block_fill88;
    wire block_fill89;
    wire block_fill90;
    wire block_fill91;
    wire block_fill92;
    wire block_fill93;
    wire block_fill94;
    wire block_fill95;
    wire block_fill96;
    wire block_fill97;
    wire block_fill98;
    wire block_fill99;
   
    //these two values dictate the center of the block, incrementing and decrementing them leads the block to move in certain directions
    reg [9:0] xpos, ypos;
    reg [3:0] row, col;
    reg [7:0] state;
    reg [7:0] tiles_left;
    reg [3:0] xcoord, ycoord;
   
    parameter BLUE   = 12'b0000_0000_1111;
    parameter GREEN   = 12'b0000_1111_0000;
    parameter RED   = 12'b1111_0000_0000;
    parameter PURPLE   = 12'b1111_0000_1111;
    parameter BLACK   = 12'b0010_0010_0010;
    parameter GREY   = 12'b0011_0011_0011;
    parameter MAROON   = 12'b1111_0000_1000;
    parameter TURQUOISE   = 12'b1111_1111_0000;
    parameter LIGHTGREY   = 12'b0101_0101_0101;
    parameter LIGHTERGREY   = 12'b0111_0111_0111;
    parameter LIGHTESTGREY =  12'b1010_1010_1010;


    
    localparam
    START_SCR =     8'b00000001, // Display title screen
    SETUP =         8'b00000010, // Generate grid with blank spaces and bombs
    NUM_COMP =      8'b00000100, // Compute and store numbers based on bomb locations
    IDLE =          8'b00001000, // Waiting for user to click (L/R/U/D movement occurs here)
    B_CHECK =       8'b00010000, // Check if clicked on position is a bomb
    NOT_B =         8'b00100000, // If not bomb, Display number 
    LOSE =          8'b01000000, // Display lose screen
    WIN =           8'b10000000; // Display win screen


    reg [9:0] bombs [9:0];
    reg [9:0] selected_tiles [9:0];
    reg [3:0] b_count [0:9][0:9];
    reg [11:0] tile_color [0:9][0:9];
    reg [3:0] bomb_count;
    reg right_pressed, left_pressed, up_pressed, down_pressed, select_pressed;
   
    /*when outputting the rgb value in an always block like this, make sure to include the if(~bright) statement, as this ensures the monitor
    will output some data to every pixel and not just the images you are trying to display*/
    always@ (*) begin
        if(~bright )    //force black if not inside the display area
            rgb = 12'b0000_0000_0000;
        else if (block_fill)
        begin
            if(select)
                rgb = RED;
            else
                rgb = LIGHTERGREY;
        end
       else if (block_fill00)
        begin
            if (selected_tiles[0][0] == 1)
                rgb = tile_color[0][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill01)
        begin
            if (selected_tiles[0][1] == 1)
                rgb = tile_color[0][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill02)
        begin
            if (selected_tiles[0][2] == 1)
                rgb = tile_color[0][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill03)
        begin
            if (selected_tiles[0][3] == 1)
                rgb = tile_color[0][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill04)
        begin
            if (selected_tiles[0][4] == 1)
                rgb = tile_color[0][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill05)
        begin
            if (selected_tiles[0][5] == 1)
                rgb = tile_color[0][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill06)
        begin
            if (selected_tiles[0][6] == 1)
                rgb = tile_color[0][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill07)
        begin
            if (selected_tiles[0][7] == 1)
                rgb = tile_color[0][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill08)
        begin
            if (selected_tiles[0][8] == 1)
                rgb = tile_color[0][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill09)
        begin
            if (selected_tiles[0][9] == 1)
                rgb = tile_color[0][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill10)
        begin
            if (selected_tiles[1][0] == 1)
                rgb = tile_color[1][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill11)
        begin
            if (selected_tiles[1][1] == 1)
                rgb = tile_color[1][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill12)
        begin
            if (selected_tiles[1][2] == 1)
                rgb = tile_color[1][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill13)
        begin
            if (selected_tiles[1][3] == 1)
                rgb = tile_color[1][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill14)
        begin
            if (selected_tiles[1][4] == 1)
                rgb = tile_color[1][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill15)
        begin
            if (selected_tiles[1][5] == 1)
                rgb = tile_color[1][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill16)
        begin
            if (selected_tiles[1][6] == 1)
                rgb = tile_color[1][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill17)
        begin
            if (selected_tiles[1][7] == 1)
                rgb = tile_color[1][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill18)
        begin
            if (selected_tiles[1][8] == 1)
                rgb = tile_color[1][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill19)
        begin
            if (selected_tiles[1][9] == 1)
                rgb = tile_color[1][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill20)
        begin
            if (selected_tiles[2][0] == 1)
                rgb = tile_color[2][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill21)
        begin
            if (selected_tiles[2][1] == 1)
                rgb = tile_color[2][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill22)
        begin
            if (selected_tiles[2][2] == 1)
                rgb = tile_color[2][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill23)
        begin
            if (selected_tiles[2][3] == 1)
                rgb = tile_color[2][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill24)
        begin
            if (selected_tiles[2][4] == 1)
                rgb = tile_color[2][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill25)
        begin
            if (selected_tiles[2][5] == 1)
                rgb = tile_color[2][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill26)
        begin
            if (selected_tiles[2][6] == 1)
                rgb = tile_color[2][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill27)
        begin
            if (selected_tiles[2][7] == 1)
                rgb = tile_color[2][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill28)
        begin
            if (selected_tiles[2][8] == 1)
                rgb = tile_color[2][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill29)
        begin
            if (selected_tiles[2][9] == 1)
                rgb = tile_color[2][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill30)
        begin
            if (selected_tiles[3][0] == 1)
                rgb = tile_color[3][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill31)
        begin
            if (selected_tiles[3][1] == 1)
                rgb = tile_color[3][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill32)
        begin
            if (selected_tiles[3][2] == 1)
                rgb = tile_color[3][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill33)
        begin
            if (selected_tiles[3][3] == 1)
                rgb = tile_color[3][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill34)
        begin
            if (selected_tiles[3][4] == 1)
                rgb = tile_color[3][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill35)
        begin
            if (selected_tiles[3][5] == 1)
                rgb = tile_color[3][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill36)
        begin
            if (selected_tiles[3][6] == 1)
                rgb = tile_color[3][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill37)
        begin
            if (selected_tiles[3][7] == 1)
                rgb = tile_color[3][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill38)
        begin
            if (selected_tiles[3][8] == 1)
                rgb = tile_color[3][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill39)
        begin
            if (selected_tiles[3][9] == 1)
                rgb = tile_color[3][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill40)
        begin
            if (selected_tiles[4][0] == 1)
                rgb = tile_color[4][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill41)
        begin
            if (selected_tiles[4][1] == 1)
                rgb = tile_color[4][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill42)
        begin
            if (selected_tiles[4][2] == 1)
                rgb = tile_color[4][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill43)
        begin
            if (selected_tiles[4][3] == 1)
                rgb = tile_color[4][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill44)
        begin
            if (selected_tiles[4][4] == 1)
                rgb = tile_color[4][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill45)
        begin
            if (selected_tiles[4][5] == 1)
                rgb = tile_color[4][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill46)
        begin
            if (selected_tiles[4][6] == 1)
                rgb = tile_color[4][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill47)
        begin
            if (selected_tiles[4][7] == 1)
                rgb = tile_color[4][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill48)
        begin
            if (selected_tiles[4][8] == 1)
                rgb = tile_color[4][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill49)
        begin
            if (selected_tiles[4][9] == 1)
                rgb = tile_color[4][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill50)
        begin
            if (selected_tiles[5][0] == 1)
                rgb = tile_color[5][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill51)
        begin
            if (selected_tiles[5][1] == 1)
                rgb = tile_color[5][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill52)
        begin
            if (selected_tiles[5][2] == 1)
                rgb = tile_color[5][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill53)
        begin
            if (selected_tiles[5][3] == 1)
                rgb = tile_color[5][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill54)
        begin
            if (selected_tiles[5][4] == 1)
                rgb = tile_color[5][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill55)
        begin
            if (selected_tiles[5][5] == 1)
                rgb = tile_color[5][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill56)
        begin
            if (selected_tiles[5][6] == 1)
                rgb = tile_color[5][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill57)
        begin
            if (selected_tiles[5][7] == 1)
                rgb = tile_color[5][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill58)
        begin
            if (selected_tiles[5][8] == 1)
                rgb = tile_color[5][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill59)
        begin
            if (selected_tiles[5][9] == 1)
                rgb = tile_color[5][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill60)
        begin
            if (selected_tiles[6][0] == 1)
                rgb = tile_color[6][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill61)
        begin
            if (selected_tiles[6][1] == 1)
                rgb = tile_color[6][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill62)
        begin
            if (selected_tiles[6][2] == 1)
                rgb = tile_color[6][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill63)
        begin
            if (selected_tiles[6][3] == 1)
                rgb = tile_color[6][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill64)
        begin
            if (selected_tiles[6][4] == 1)
                rgb = tile_color[6][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill65)
        begin
            if (selected_tiles[6][5] == 1)
                rgb = tile_color[6][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill66)
        begin
            if (selected_tiles[6][6] == 1)
                rgb = tile_color[6][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill67)
        begin
            if (selected_tiles[6][7] == 1)
                rgb = tile_color[6][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill68)
        begin
            if (selected_tiles[6][8] == 1)
                rgb = tile_color[6][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill69)
        begin
            if (selected_tiles[6][9] == 1)
                rgb = tile_color[6][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill70)
        begin
            if (selected_tiles[7][0] == 1)
                rgb = tile_color[7][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill71)
        begin
            if (selected_tiles[7][1] == 1)
                rgb = tile_color[7][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill72)
        begin
            if (selected_tiles[7][2] == 1)
                rgb = tile_color[7][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill73)
        begin
            if (selected_tiles[7][3] == 1)
                rgb = tile_color[7][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill74)
        begin
            if (selected_tiles[7][4] == 1)
                rgb = tile_color[7][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill75)
        begin
            if (selected_tiles[7][5] == 1)
                rgb = tile_color[7][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill76)
        begin
            if (selected_tiles[7][6] == 1)
                rgb = tile_color[7][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill77)
        begin
            if (selected_tiles[7][7] == 1)
                rgb = tile_color[7][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill78)
        begin
            if (selected_tiles[7][8] == 1)
                rgb = tile_color[7][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill79)
        begin
            if (selected_tiles[7][9] == 1)
                rgb = tile_color[7][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill80)
        begin
            if (selected_tiles[8][0] == 1)
                rgb = tile_color[8][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill81)
        begin
            if (selected_tiles[8][1] == 1)
                rgb = tile_color[8][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill82)
        begin
            if (selected_tiles[8][2] == 1)
                rgb = tile_color[8][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill83)
        begin
            if (selected_tiles[8][3] == 1)
                rgb = tile_color[8][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill84)
        begin
            if (selected_tiles[8][4] == 1)
                rgb = tile_color[8][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill85)
        begin
            if (selected_tiles[8][5] == 1)
                rgb = tile_color[8][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill86)
        begin
            if (selected_tiles[8][6] == 1)
                rgb = tile_color[8][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill87)
        begin
            if (selected_tiles[8][7] == 1)
                rgb = tile_color[8][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill88)
        begin
            if (selected_tiles[8][8] == 1)
                rgb = tile_color[8][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill89)
        begin
            if (selected_tiles[8][9] == 1)
                rgb = tile_color[8][9];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill90)
        begin
            if (selected_tiles[9][0] == 1)
                rgb = tile_color[9][0];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill91)
        begin
            if (selected_tiles[9][1] == 1)
                rgb = tile_color[9][1];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill92)
        begin
            if (selected_tiles[9][2] == 1)
                rgb = tile_color[9][2];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill93)
        begin
            if (selected_tiles[9][3] == 1)
                rgb = tile_color[9][3];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill94)
        begin
            if (selected_tiles[9][4] == 1)
                rgb = tile_color[9][4];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill95)
        begin
            if (selected_tiles[9][5] == 1)
                rgb = tile_color[9][5];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill96)
        begin
            if (selected_tiles[9][6] == 1)
                rgb = tile_color[9][6];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill97)
        begin
            if (selected_tiles[9][7] == 1)
                rgb = tile_color[9][7];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill98)
        begin
            if (selected_tiles[9][8] == 1)
                rgb = tile_color[9][8];
            else
                rgb = LIGHTGREY;
        end
        else if (block_fill99)
        begin
            if (selected_tiles[9][9] == 1)
                rgb = tile_color[9][9];
            else
                rgb = LIGHTGREY;
        end




		
        else  
            rgb=background;
    end
   
assign block_fill = (vCount >= (ypos-24) && vCount <= (ypos+24) && hCount >= (xpos-24) && hCount <= (xpos+24)) && !(vCount >= (ypos-22) && vCount <= (ypos+22) && hCount >= (xpos-22) && hCount <= (xpos+22));
assign block_fill00	=vCount>=(38) && vCount<=(82) && hCount>=(147) && hCount<=(191);
assign block_fill01	=vCount>=(38) && vCount<=(82) && hCount>=(195) && hCount<=(239);
assign block_fill02	=vCount>=(38) && vCount<=(82) && hCount>=(243) && hCount<=(287);
assign block_fill03	=vCount>=(38) && vCount<=(82) && hCount>=(291) && hCount<=(335);
assign block_fill04	=vCount>=(38) && vCount<=(82) && hCount>=(339) && hCount<=(383);
assign block_fill05	=vCount>=(38) && vCount<=(82) && hCount>=(387) && hCount<=(431);
assign block_fill06	=vCount>=(38) && vCount<=(82) && hCount>=(435) && hCount<=(479);
assign block_fill07	=vCount>=(38) && vCount<=(82) && hCount>=(483) && hCount<=(527);
assign block_fill08	=vCount>=(38) && vCount<=(82) && hCount>=(531) && hCount<=(575);
assign block_fill09	=vCount>=(38) && vCount<=(82) && hCount>=(579) && hCount<=(623);
assign block_fill10 =vCount>=(86) && vCount<=(130) && hCount>=(147) && hCount<=(191);
assign block_fill11 =vCount>=(86) && vCount<=(130) && hCount>=(195) && hCount<=(239);
assign block_fill12 =vCount>=(86) && vCount<=(130) && hCount>=(243) && hCount<=(287);
assign block_fill13 =vCount>=(86) && vCount<=(130) && hCount>=(291) && hCount<=(335);
assign block_fill14 =vCount>=(86) && vCount<=(130) && hCount>=(339) && hCount<=(383);
assign block_fill15 =vCount>=(86) && vCount<=(130) && hCount>=(387) && hCount<=(431);
assign block_fill16 =vCount>=(86) && vCount<=(130) && hCount>=(435) && hCount<=(479);
assign block_fill17 =vCount>=(86) && vCount<=(130) && hCount>=(483) && hCount<=(527);
assign block_fill18 =vCount>=(86) && vCount<=(130) && hCount>=(531) && hCount<=(575);
assign block_fill19 =vCount>=(86) && vCount<=(130) && hCount>=(579) && hCount<=(623);
assign block_fill20 =vCount>=(134) && vCount<=(178) && hCount>=(147) && hCount<=(191);
assign block_fill21 =vCount>=(134) && vCount<=(178) && hCount>=(195) && hCount<=(239);
assign block_fill22 =vCount>=(134) && vCount<=(178) && hCount>=(243) && hCount<=(287);
assign block_fill23 =vCount>=(134) && vCount<=(178) && hCount>=(291) && hCount<=(335);
assign block_fill24 =vCount>=(134) && vCount<=(178) && hCount>=(339) && hCount<=(383);
assign block_fill25 =vCount>=(134) && vCount<=(178) && hCount>=(387) && hCount<=(431);
assign block_fill26 =vCount>=(134) && vCount<=(178) && hCount>=(435) && hCount<=(479);
assign block_fill27 =vCount>=(134) && vCount<=(178) && hCount>=(483) && hCount<=(527);
assign block_fill28 =vCount>=(134) && vCount<=(178) && hCount>=(531) && hCount<=(575);
assign block_fill29 =vCount>=(134) && vCount<=(178) && hCount>=(579) && hCount<=(623);
assign block_fill30 =vCount>=(182) && vCount<=(226) && hCount>=(147) && hCount<=(191);
assign block_fill31 =vCount>=(182) && vCount<=(226) && hCount>=(195) && hCount<=(239);
assign block_fill32 =vCount>=(182) && vCount<=(226) && hCount>=(243) && hCount<=(287);
assign block_fill33 =vCount>=(182) && vCount<=(226) && hCount>=(291) && hCount<=(335);
assign block_fill34 =vCount>=(182) && vCount<=(226) && hCount>=(339) && hCount<=(383);
assign block_fill35 =vCount>=(182) && vCount<=(226) && hCount>=(387) && hCount<=(431);
assign block_fill36 =vCount>=(182) && vCount<=(226) && hCount>=(435) && hCount<=(479);
assign block_fill37 =vCount>=(182) && vCount<=(226) && hCount>=(483) && hCount<=(527);
assign block_fill38 =vCount>=(182) && vCount<=(226) && hCount>=(531) && hCount<=(575);
assign block_fill39 =vCount>=(182) && vCount<=(226) && hCount>=(579) && hCount<=(623);
assign block_fill40 =vCount>=(230) && vCount<=(274) && hCount>=(147) && hCount<=(191);
assign block_fill41 =vCount>=(230) && vCount<=(274) && hCount>=(195) && hCount<=(239);
assign block_fill42 =vCount>=(230) && vCount<=(274) && hCount>=(243) && hCount<=(287);
assign block_fill43 =vCount>=(230) && vCount<=(274) && hCount>=(291) && hCount<=(335);
assign block_fill44 =vCount>=(230) && vCount<=(274) && hCount>=(339) && hCount<=(383);
assign block_fill45 =vCount>=(230) && vCount<=(274) && hCount>=(387) && hCount<=(431);
assign block_fill46 =vCount>=(230) && vCount<=(274) && hCount>=(435) && hCount<=(479);
assign block_fill47 =vCount>=(230) && vCount<=(274) && hCount>=(483) && hCount<=(527);
assign block_fill48 =vCount>=(230) && vCount<=(274) && hCount>=(531) && hCount<=(575);
assign block_fill49 =vCount>=(230) && vCount<=(274) && hCount>=(579) && hCount<=(623);
assign block_fill50 =vCount>=(278) && vCount<=(322) && hCount>=(147) && hCount<=(191);
assign block_fill51 =vCount>=(278) && vCount<=(322) && hCount>=(195) && hCount<=(239);
assign block_fill52 =vCount>=(278) && vCount<=(322) && hCount>=(243) && hCount<=(287);
assign block_fill53 =vCount>=(278) && vCount<=(322) && hCount>=(291) && hCount<=(335);
assign block_fill54 =vCount>=(278) && vCount<=(322) && hCount>=(339) && hCount<=(383);
assign block_fill55 =vCount>=(278) && vCount<=(322) && hCount>=(387) && hCount<=(431);
assign block_fill56 =vCount>=(278) && vCount<=(322) && hCount>=(435) && hCount<=(479);
assign block_fill57 =vCount>=(278) && vCount<=(322) && hCount>=(483) && hCount<=(527);
assign block_fill58 =vCount>=(278) && vCount<=(322) && hCount>=(531) && hCount<=(575);
assign block_fill59 =vCount>=(278) && vCount<=(322) && hCount>=(579) && hCount<=(623);
assign block_fill60 =vCount>=(326) && vCount<=(370) && hCount>=(147) && hCount<=(191);
assign block_fill61 =vCount>=(326) && vCount<=(370) && hCount>=(195) && hCount<=(239);
assign block_fill62 =vCount>=(326) && vCount<=(370) && hCount>=(243) && hCount<=(287);
assign block_fill63 =vCount>=(326) && vCount<=(370) && hCount>=(291) && hCount<=(335);
assign block_fill64 =vCount>=(326) && vCount<=(370) && hCount>=(339) && hCount<=(383);
assign block_fill65 =vCount>=(326) && vCount<=(370) && hCount>=(387) && hCount<=(431);
assign block_fill66 =vCount>=(326) && vCount<=(370) && hCount>=(435) && hCount<=(479);
assign block_fill67 =vCount>=(326) && vCount<=(370) && hCount>=(483) && hCount<=(527);
assign block_fill68 =vCount>=(326) && vCount<=(370) && hCount>=(531) && hCount<=(575);
assign block_fill69 =vCount>=(326) && vCount<=(370) && hCount>=(579) && hCount<=(623);
assign block_fill70 =vCount>=(374) && vCount<=(418) && hCount>=(147) && hCount<=(191);
assign block_fill71 =vCount>=(374) && vCount<=(418) && hCount>=(195) && hCount<=(239);
assign block_fill72 =vCount>=(374) && vCount<=(418) && hCount>=(243) && hCount<=(287);
assign block_fill73 =vCount>=(374) && vCount<=(418) && hCount>=(291) && hCount<=(335);
assign block_fill74 =vCount>=(374) && vCount<=(418) && hCount>=(339) && hCount<=(383);
assign block_fill75 =vCount>=(374) && vCount<=(418) && hCount>=(387) && hCount<=(431);
assign block_fill76 =vCount>=(374) && vCount<=(418) && hCount>=(435) && hCount<=(479);
assign block_fill77 =vCount>=(374) && vCount<=(418) && hCount>=(483) && hCount<=(527);
assign block_fill78 =vCount>=(374) && vCount<=(418) && hCount>=(531) && hCount<=(575);
assign block_fill79 =vCount>=(374) && vCount<=(418) && hCount>=(579) && hCount<=(623);
assign block_fill80 =vCount>=(422) && vCount<=(466) && hCount>=(147) && hCount<=(191);
assign block_fill81 =vCount>=(422) && vCount<=(466) && hCount>=(195) && hCount<=(239);
assign block_fill82 =vCount>=(422) && vCount<=(466) && hCount>=(243) && hCount<=(287);
assign block_fill83 =vCount>=(422) && vCount<=(466) && hCount>=(291) && hCount<=(335);
assign block_fill84 =vCount>=(422) && vCount<=(466) && hCount>=(339) && hCount<=(383);
assign block_fill85 =vCount>=(422) && vCount<=(466) && hCount>=(387) && hCount<=(431);
assign block_fill86 =vCount>=(422) && vCount<=(466) && hCount>=(435) && hCount<=(479);
assign block_fill87 =vCount>=(422) && vCount<=(466) && hCount>=(483) && hCount<=(527);
assign block_fill88 =vCount>=(422) && vCount<=(466) && hCount>=(531) && hCount<=(575);
assign block_fill89 =vCount>=(422) && vCount<=(466) && hCount>=(579) && hCount<=(623);
assign block_fill90 =vCount>=(470) && vCount<=(514) && hCount>=(147) && hCount<=(191);
assign block_fill91 =vCount>=(470) && vCount<=(514) && hCount>=(195) && hCount<=(239);
assign block_fill92 =vCount>=(470) && vCount<=(514) && hCount>=(243) && hCount<=(287);
assign block_fill93 =vCount>=(470) && vCount<=(514) && hCount>=(291) && hCount<=(335);
assign block_fill94 =vCount>=(470) && vCount<=(514) && hCount>=(339) && hCount<=(383);
assign block_fill95 =vCount>=(470) && vCount<=(514) && hCount>=(387) && hCount<=(431);
assign block_fill96 =vCount>=(470) && vCount<=(514) && hCount>=(435) && hCount<=(479);
assign block_fill97 =vCount>=(470) && vCount<=(514) && hCount>=(483) && hCount<=(527);
assign block_fill98 =vCount>=(470) && vCount<=(514) && hCount>=(531) && hCount<=(575);
assign block_fill99 =vCount>=(470) && vCount<=(514) && hCount>=(579) && hCount<=(623);

always @(posedge clk, posedge rst)


  begin  : CU_n_DU
    if (rst)
       begin
          state <= SETUP;
          ypos <= 60;
          xpos <= 169;
          xcoord <= 0;
          ycoord <= 0;
          tiles_left <= 100;
          background <= 12'b0000_0000_0000;

          selected_tiles[0][0] <= 1'b0;
selected_tiles[0][1] <= 1'b0;
selected_tiles[0][2] <= 1'b0;
selected_tiles[0][3] <= 1'b0;
selected_tiles[0][4] <= 1'b0;
selected_tiles[0][5] <= 1'b0;
selected_tiles[0][6] <= 1'b0;
selected_tiles[0][7] <= 1'b0;
selected_tiles[0][8] <= 1'b0;
selected_tiles[0][9] <= 1'b0;
selected_tiles[1][0] <= 1'b0;
selected_tiles[1][1] <= 1'b0;
selected_tiles[1][2] <= 1'b0;
selected_tiles[1][3] <= 1'b0;
selected_tiles[1][4] <= 1'b0;
selected_tiles[1][5] <= 1'b0;
selected_tiles[1][6] <= 1'b0;
selected_tiles[1][7] <= 1'b0;
selected_tiles[1][8] <= 1'b0;
selected_tiles[1][9] <= 1'b0;
selected_tiles[2][0] <= 1'b0;
selected_tiles[2][1] <= 1'b0;
selected_tiles[2][2] <= 1'b0;
selected_tiles[2][3] <= 1'b0;
selected_tiles[2][4] <= 1'b0;
selected_tiles[2][5] <= 1'b0;
selected_tiles[2][6] <= 1'b0;
selected_tiles[2][7] <= 1'b0;
selected_tiles[2][8] <= 1'b0;
selected_tiles[2][9] <= 1'b0;
selected_tiles[3][0] <= 1'b0;
selected_tiles[3][1] <= 1'b0;
selected_tiles[3][2] <= 1'b0;
selected_tiles[3][3] <= 1'b0;
selected_tiles[3][4] <= 1'b0;
selected_tiles[3][5] <= 1'b0;
selected_tiles[3][6] <= 1'b0;
selected_tiles[3][7] <= 1'b0;
selected_tiles[3][8] <= 1'b0;
selected_tiles[3][9] <= 1'b0;
selected_tiles[4][0] <= 1'b0;
selected_tiles[4][1] <= 1'b0;
selected_tiles[4][2] <= 1'b0;
selected_tiles[4][3] <= 1'b0;
selected_tiles[4][4] <= 1'b0;
selected_tiles[4][5] <= 1'b0;
selected_tiles[4][6] <= 1'b0;
selected_tiles[4][7] <= 1'b0;
selected_tiles[4][8] <= 1'b0;
selected_tiles[4][9] <= 1'b0;
selected_tiles[5][0] <= 1'b0;
selected_tiles[5][1] <= 1'b0;
selected_tiles[5][2] <= 1'b0;
selected_tiles[5][3] <= 1'b0;
selected_tiles[5][4] <= 1'b0;
selected_tiles[5][5] <= 1'b0;
selected_tiles[5][6] <= 1'b0;
selected_tiles[5][7] <= 1'b0;
selected_tiles[5][8] <= 1'b0;
selected_tiles[5][9] <= 1'b0;
selected_tiles[6][0] <= 1'b0;
selected_tiles[6][1] <= 1'b0;
selected_tiles[6][2] <= 1'b0;
selected_tiles[6][3] <= 1'b0;
selected_tiles[6][4] <= 1'b0;
selected_tiles[6][5] <= 1'b0;
selected_tiles[6][6] <= 1'b0;
selected_tiles[6][7] <= 1'b0;
selected_tiles[6][8] <= 1'b0;
selected_tiles[6][9] <= 1'b0;
selected_tiles[7][0] <= 1'b0;
selected_tiles[7][1] <= 1'b0;
selected_tiles[7][2] <= 1'b0;
selected_tiles[7][3] <= 1'b0;
selected_tiles[7][4] <= 1'b0;
selected_tiles[7][5] <= 1'b0;
selected_tiles[7][6] <= 1'b0;
selected_tiles[7][7] <= 1'b0;
selected_tiles[7][8] <= 1'b0;
selected_tiles[7][9] <= 1'b0;
selected_tiles[8][0] <= 1'b0;
selected_tiles[8][1] <= 1'b0;
selected_tiles[8][2] <= 1'b0;
selected_tiles[8][3] <= 1'b0;
selected_tiles[8][4] <= 1'b0;
selected_tiles[8][5] <= 1'b0;
selected_tiles[8][6] <= 1'b0;
selected_tiles[8][7] <= 1'b0;
selected_tiles[8][8] <= 1'b0;
selected_tiles[8][9] <= 1'b0;
selected_tiles[9][0] <= 1'b0;
selected_tiles[9][1] <= 1'b0;
selected_tiles[9][2] <= 1'b0;
selected_tiles[9][3] <= 1'b0;
selected_tiles[9][4] <= 1'b0;
selected_tiles[9][5] <= 1'b0;
selected_tiles[9][6] <= 1'b0;
selected_tiles[9][7] <= 1'b0;
selected_tiles[9][8] <= 1'b0;
selected_tiles[9][9] <= 1'b0;




    end
    else
       begin
         //(* full_case, parallel_case *)
         case (state)
            //START_SCR :
             // begin
                 //
              //end
            SETUP :
                begin
                    // once done we will have an array of 10 random locations for the bombs
                    bombs[1][2] <= 1;
                    bombs[2][6] <= 1;
                    bombs[2][4] <= 1;
                    bombs[4][2] <= 1;
                    bombs[6][2] <= 1;
                    bombs[5][5] <= 1;
                    bombs[8][7] <= 1;
                    bombs[9][1] <= 1;
                    bombs[5][6] <= 1;
                    bombs[7][3] <= 1;
                    
                    //prepare for num_comp state
                    row <= 0;
                    col <= 0;
                    state <= NUM_COMP;
                end
            NUM_COMP :
                begin
                    bomb_count = 0;
                    // check each 8 squares surrounding
                    if((row != 0) && (col != 0))
                        begin
                            if(bombs[row - 1][col - 1] == 1)
                                bomb_count = bomb_count + 1;
                        end
                    if(row != 0)
                        begin
                            if(bombs[row - 1][col] == 1)
                                bomb_count = bomb_count + 1;
                        end
                    if((row != 0) && (col != 9))
                        begin
                            if(bombs[row - 1][col + 1] == 1)
                                bomb_count = bomb_count + 1;
                        end
                    if(col != 0)
                        begin
                            if(bombs[row][col - 1] == 1)
                                bomb_count = bomb_count + 1;
                        end
                    if(col != 9)
                        begin
                            if(bombs[row][col + 1] == 1)
                                bomb_count = bomb_count + 1;
                        end
                    if((row != 9) && (col != 0))
                        begin
                            if(bombs[row + 1][col - 1] == 1)
                                bomb_count = bomb_count + 1;
                         end
                    if(row != 9)
                        begin
                            if(bombs[row + 1][col] == 1)
                                bomb_count = bomb_count + 1;
                        end
                    if((row != 9) && (col != 9))
                        begin
                            if(bombs[row + 1][col + 1] == 1)
                                bomb_count = bomb_count + 1;
                        end
                        
                    b_count[row][col] <= bomb_count;
                    //selected_tiles[row][col] <= 0;
                    if(bomb_count == 0)
                        tile_color[row][col] <= LIGHTESTGREY;
                    if(bomb_count == 1)
                        tile_color[row][col] <= BLUE;
                    if(bomb_count == 2)
                        tile_color[row][col] <= GREEN;
                    if(bomb_count == 3)
                        tile_color[row][col] <= RED;
                    if(bomb_count == 4)
                        tile_color[row][col] <= PURPLE;
                    if(bomb_count == 5)
                        tile_color[row][col] <= BLACK;
                    if(bomb_count == 6)
                        tile_color[row][col] <= GREY;
                    if(bomb_count == 7)
                        tile_color[row][col] <= MAROON;
                    if(bomb_count == 8)
                        tile_color[row][col] <= TURQUOISE;


                    row <= row + 1;
                    if(row == 9)
                    begin
                        col <= col + 1;
                        row <= 0;
                    end
                    if((col == 9) && (row == 9))
                        state <= IDLE;	
                end	
            IDLE :
                //if(center)
                  //state <= B_CHECK;
                begin
                    if(right)
                        right_pressed <= 1'b1;
                    if(left)
                        left_pressed <= 1'b1;
                    if(up)
                        up_pressed <= 1'b1;
                    if(down)
                        down_pressed <= 1'b1;
                    if(select)
                        select_pressed <= 1'b1;
                    
                    if(right_pressed)
                        begin
                            if(!right)
                                begin
                                    xpos<=xpos+48; //change the amount you increment to make the speed faster
                                    xcoord<=xcoord+1;
                                    if(xpos >= 601) //these are rough values to attempt looping around    
                                        xpos<=601;
                                    if(xcoord >= 9)
                                      xcoord <= 9;
                                    right_pressed <= 1'b0;  
                                end           
                        end
                    else if(left_pressed)
                        begin
                            if(!left)
                                begin
                                    xpos<=xpos-48;
                                    xcoord<=xcoord-1;
                                    if(xpos <= 169)
                                        xpos<=169;
                                    if(xcoord <= 0)
                                      xcoord <= 0;
                                    left_pressed <= 1'b0;  
                                end
                        end
                    else if(up_pressed)
                        begin
                            if(!up)
                                begin
                                    ypos<=ypos-48;
                                    ycoord<=ycoord-1;
                                    if(ypos <= 60)
                                        ypos<=60;
                                    if(ycoord <= 0)
                                      ycoord <= 0;
                                    up_pressed <= 1'b0;  
                                end
                        end
                    else if(down_pressed)
                        begin
                            if(!down)
                                begin
                                    ypos<=ypos+48;
                                    ycoord<=ycoord+1;
                                    if(ypos >= 492)
                                        ypos<=492;
                                    if(ycoord >= 9)
                                      ycoord <= 9;
                                    down_pressed <= 1'b0;  
                                end
                        end
                    else if(select_pressed)
                        begin
                            
                            if(!select)
                                begin
                                    state <= B_CHECK;
                                    select_pressed <= 1'b0;
                                end
                        end
                end
        

            B_CHECK :
                begin  
                    if(bombs[ycoord][xcoord] == 1)
                        state <= LOSE;
                    else
                        state <= NOT_B;
                        
                end    
            NOT_B :
                begin  
                    selected_tiles[ycoord][xcoord] <= 1;
                    if(tiles_left == 11)
                        state <= WIN;
                    else
                    begin
                        tiles_left <= tiles_left - 1;
                        state <= IDLE;
                    end
                end    

            LOSE :
                begin  
                    background <= 12'b1111_0000_0000;
                end    
            WIN :
                begin  
                    background <= 12'b0000_1111_0000;
                end    
      endcase
    end
  end 
endmodule

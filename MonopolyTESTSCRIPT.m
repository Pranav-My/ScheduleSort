clc;
clear all;
close all;
obj = simpleGameEngine('pixil-frame-0.png',16,16,10);
b = 81;
Game_Matrix = [b 1 1 1 1 1 b;
    21 b 41 b 42 b 31;
    21 b 51 b 52 b 31;
    21 b 61 b 62 b 31;
    21 b 71 b 72 b 31;
    21 b b b b b 31;
    b 11 11 11 11 11 b];
drawScene(obj,Game_Matrix);
title('Select Your Semester 1 Classes')
science = 0;
math = 0;
english = 0;
history = 0;
classes = [science, math, english, history];
x = sum(classes);
while x < 4
    [r,c] = getMouseInput(obj);
    if r == 1 && (c >= 2 && c <= 6) && math < 1
        Game_Matrix(r,c) = 6;
        drawScene(obj,Game_Matrix);
        math = math +1;
        x = sum(classes);
    elseif r == 7 && (c >= 2 && c <= 6) && english < 1
        Game_Matrix(r,c) = 16;
        drawScene(obj,Game_Matrix);
        english = english+1;
        x = sum(classes);
    elseif c == 1 && (r >= 2 && r <= 6) && history < 1
        Game_Matrix(r,c) = 26;
        drawScene(obj,Game_Matrix);
        history = history+1;
        x = sum(classes);
    elseif c == 7 && (r >= 2 && r <= 6) && science < 1
        Game_Matrix(r,c) = 36;
        drawScene(obj,Game_Matrix);
        science = science+1;
        x = sum(classes);
    end
end
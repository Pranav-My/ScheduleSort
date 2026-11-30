clc;
clear all;
close all;

game = simpleGameEngine('gameSprites.png',32,32,10);

%BASIC
blank = 73;
next = 83;
submit = 84;
year1 = 6;
year2 = 7;
year3 = 8;
year4 = 9;
year5 = 10;
sem_1 = 81;
sem_2 = 82;
right = 1;
down = 2;
left = 3;
sort = 93;

%CHARACTERS
grad = 4;
OSU_Logo = 5;
notebook = 74;
open_book = 75;
computer = 76;
micro_board = 77;
robot = 78;

%TITLE
mech = 86;
s_mech = 88;
comp = 87;
s_comp = 89;

%COLORS
ENGR = 11; %ALL
PHYS = 12; %ALL
CHEM = 13; %ALL
CSE = 14; %CSE
ISE =  15; %MECH
MATH = 16;%ALL
STAT = 17;%ALL
ECE = 18; %CSE
MECH = 19; %MECH
MATS = 20; %MECH
PHILO = 91; %CSE

%CLASSES:
%ALL
ENGR_ALL = 21:23;
CHEM_ALL = 90;

%MECHANICAL ONLY
PHYS_MECH = 24:25;
ISE_MECH = 33;
MATH_MECH = 34:39;
STAT_MECH = 45;
MATS_MECH = 72;
MECH_MECH = 57:71;
ECE_MECH = 46;

%COMPSCI ONLY
STAT_CSE = 44;
ECE_CSE_1 = 47;
ECE_CSE_2 = 100;
PHYS_CSE = 24;
CSE_CSE = [26:31 94:96 99];
MATH_CSE = 40:43;
PHILO_CSE = 92;


title_screen = [blank blank blank blank blank;
                blank mech blank comp blank;
                blank robot blank computer blank;
                blank blank blank next blank;
                blank blank blank blank blank];


comp_eng = [blank OSU_Logo blank blank blank blank blank computer blank blank blank blank submit blank blank;
            blank MATH blank year1 right sem_1 right sort right sort right sort right sort blank;
            blank ENGR blank year1 right sem_2 right sort right sort right sort right sort blank;
            blank PHYS blank year2 right sem_1 right sort right sort right sort right sort blank;
            blank ECE blank year2 right sem_2 right sort right sort right sort right sort blank;
            blank CHEM blank year3 right sem_1 right sort right sort right sort right sort blank;
            blank CSE blank year3 right sem_2 right sort right sort right sort right sort blank;
            blank STAT blank year4 right sem_1 right  sort right sort right sort right sort blank;
            blank PHILO blank year4 right sem_2 right sort right sort right sort right sort blank;
            blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
            blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
            blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
            blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank];


comp_eng_ANSWER = [blank OSU_Logo blank blank blank blank blank computer blank blank blank blank submit blank blank;
                   blank MATH blank year1 right sem_1 right MATH_CSE(1) right CSE_CSE(1) right ENGR_ALL(1) right PHYS_CSE blank;
                   blank ENGR blank year1 right sem_2 right MATH_CSE(2) right CSE_CSE(2) right ENGR_ALL(2) right CHEM_ALL blank;
                   blank PHYS blank year2 right sem_1 right MATH_CSE(3) right CSE_CSE(3) right ENGR_ALL(3) right sort blank;
                   blank ECE blank year2 right sem_2 right MATH_CSE(4) right CSE_CSE(4) right sort right sort blank;
                   blank CHEM blank year3 right sem_1 right sort right CSE_CSE(5) right sort right sort blank;
                   blank CSE blank year3 right sem_2 right sort right CSE_CSE(6) right sort right sort blank;
                   blank STAT blank year4 right sem_1 right  sort right sort right sort right sort blank;
                   blank PHILO blank year4 right sem_2 right sort right sort right sort right sort blank;
                   blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
                   blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
                   blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
                   blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank];



mech_eng = [blank OSU_Logo blank blank blank blank blank robot blank blank blank blank submit blank blank;
            blank MATH blank year1 right sem_1 right sort right sort right sort right sort blank;
            blank MECH blank year1 right sem_2 right sort right sort right sort right sort blank;
            blank ENGR blank year2 right sem_1 right sort right sort right sort right sort blank;
            blank PHYS blank year2 right sem_2 right sort right sort right sort right sort blank;
            blank CHEM blank year3 right sem_1 right sort right sort right sort right sort blank;
            blank ISE blank year3 right sem_2 right sort right sort right sort right sort blank;
            blank MATS blank year4 right sem_1 right  sort right sort right sort right sort blank;
            blank STAT blank year4 right sem_2 right sort right sort right sort right sort blank;
            blank ECE blank blank blank blank blank blank blank blank blank blank blank blank blank;
            blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
            blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank;
            blank blank blank blank blank blank blank blank blank blank blank blank blank blank blank];

mech_eng_ANSWER = [];


drawScene(game,title_screen);
title('Select Your Engineering Major')
selected_major = 0;
next_1 = 0;
comp_engineering = 1;
mechanical_engineering = 2;
while next_1 == 0
    [r,c] = getMouseInput(game);
    if r == 2 && c == 2
        title_screen(r,c) = s_mech;
        title_screen(2,4) = comp;
        drawScene(game,title_screen);
        selected_major = mechanical_engineering;
    elseif r == 2 && c == 4
        title_screen(r,c) = s_comp;
        title_screen(2,2) = mech;
        drawScene(game,title_screen);
        selected_major = comp_engineering;
    elseif r == 4 && c == 4 && selected_major == mechanical_engineering
        next_1 = 1;
        drawScene(game,mech_eng);
    elseif r == 4 && c == 4 && selected_major == comp_engineering
        next_1 = 1;
        drawScene(game,comp_eng_ANSWER);
    end
end

% s-mech - selected mech

title('Select a Subject to See Required Courses and Sort them Into Your Schedule ')
next_2 = 0;
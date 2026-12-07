clc;
clear all;
close all;

game = simpleGameEngine('gameSprites.png',32,32,10);

%BASIC
B = 73;
next = 83;
submit = 84;
back = 85;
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
wrongAnswer = 79;
checkMark = 80;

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

compSubjects = [ENGR;CHEM;STAT;ECE;PHYS;CSE;MATH;PHILO];
mechSubjects = [ENGR;CHEM;STAT;ECE;PHYS;MATH;MATS;ISE;MECH];


allClasses = [21:72 90:92 94:100];
%CLASSES:
%ALL
ENGR_ALL = [21 22 23];
CHEM_ALL = 90; 

%MECHANICAL ONLY
PHYS_MECH = [24 25];
ISE_MECH = 33;
MATH_MECH = [34 35 36; 37 38 39];
STAT_MECH = 45;
MATS_MECH = 72;
MECH_MECH = [57 58 59 60 61; 62 63 64 65 66; 67 68 69 70 71];
ECE_MECH = 46;

%COMPSCI ONLY
STAT_CSE = 44;
ECE_CSE = [47 100];
PHYS_CSE = 24; 
CSE_CSE = [26 27 28 29 30; 31 94 95 96 99]; 
MATH_CSE = [40 41 42 43];
PHILO_CSE = 92;

%Class Subject Arrays
mechClasses = {ENGR_ALL,CHEM_ALL,STAT_MECH,ECE_MECH,PHYS_MECH,MATH_MECH,MATS_MECH,ISE_MECH,MECH_MECH};
compClasses = {ENGR_ALL,CHEM_ALL,STAT_CSE,ECE_CSE,PHYS_CSE,MATH_CSE,CSE_CSE,PHILO_CSE}; %{} lets each array be a different size

title_screen = B * ones(5,5);
title_screen(2,2) = mech;
title_screen(2,4) = comp;
title_screen(3,2) = robot;
title_screen(3,4) = computer;
title_screen(4,4) = next;
               
comp_ANSWER = [B OSU_Logo B B B B B B B B B B submit B B;
    B B B year1 right sem_1 right MATH_CSE(1) right CSE_CSE(1,1) right ENGR_ALL(1) right PHYS_CSE B;
    B B B year1 right sem_2 right MATH_CSE(2) right CSE_CSE(1,2) right CSE_CSE(2,5) right ENGR_ALL(2) B;
    B B B year2 right sem_1 right MATH_CSE(3) right CSE_CSE(1,3) right STAT_CSE right ENGR_ALL(3) B;
    B B B year2 right sem_2 right MATH_CSE(4) right CSE_CSE(1,4) right ECE_CSE(1) right CHEM_ALL B;
    B B B year3 right sem_1 right CSE_CSE(2,2) right CSE_CSE(2,1) right ECE_CSE(2) right PHILO_CSE B;
    B B B year3 right sem_2 right CSE_CSE(1,5) right CSE_CSE(2,3) right sort right sort B;
    B B B year4 right sem_1 right CSE_CSE(2,4) right sort right sort right sort B;
    B B B year4 right sem_2 right sort right sort right sort right sort B;
    B B B B B B B B B B B B B B B;
    B B B B B B B B B B B B B B B;
    B B B B B B B B B B B B B B B;
    B B B B B B B B B B B B B B B];
mech_ANSWER = [B OSU_Logo B B B B B B B B B B submit B B;
    B B B year1 right sem_1 right MATH_MECH(1,3) right ENGR_ALL(1) right PHYS_MECH(1) right CHEM_ALL B;
    B B B year1 right sem_2 right MATH_MECH(2,1) right ENGR_ALL(2) right PHYS_MECH(2) right MATS_MECH B;
    B B B year2 right sem_1 right MATH_MECH(2,2) right ENGR_ALL(3) right STAT_MECH right MECH_MECH(1,1) B;
    B B B year2 right sem_2 right MATH_MECH(2,3) right MECH_MECH(1,2) right MECH_MECH(1,3) right MECH_MECH(1,5) B;
    B B B year3 right sem_1 right ECE_MECH right MECH_MECH(1,4) right MECH_MECH(2,1) right MECH_MECH(2,2) B;
    B B B year3 right sem_2 right MECH_MECH(2,3) right MECH_MECH(2,4) right MECH_MECH(2,5) right ISE_MECH B;
    B B B year4 right sem_1 right MECH_MECH(3,1) right MECH_MECH(3,2) right MECH_MECH(3,3) right sort B;
    B B B year4 right sem_2 right MECH_MECH(3,4) right MECH_MECH(3,5) right sort right sort B;
    B B B B B B B B B B B B B B B;
    B B B B B B B B B B B B B B B;
    B B B B B B B B B B B B B B B;
    B B B B B B B B B B B B B B B];


gameboard = [B OSU_Logo B B B B B B B B B B submit B B;
            B B B year1 right sem_1 right sort right sort right sort right sort B;
            B B B year1 right sem_2 right sort right sort right sort right sort B;
            B B B year2 right sem_1 right sort right sort right sort right sort B;
            B B B year2 right sem_2 right sort right sort right sort right sort B;
            B B B year3 right sem_1 right sort right sort right sort right sort B;
            B B B year3 right sem_2 right sort right sort right sort right sort B;
            B B B year4 right sem_1 right  sort right sort right sort right sort B;
            B B B year4 right sem_2 right sort right sort right sort right sort B;
            B B B B B B B B B B B B B B B;
            B B B B B B B B B B B B B B B;
            B back B B B B B B B B B B B B B;
            B B B B B B B B B B B B B B B];
classDisplay = B*ones(4,12);
drawScene(game,title_screen);
title('Schedule Sort','Select Your Engineering Major')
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
        classes = mechClasses;
        gameboard(1,8) = robot;
        gameboard(2:10,2) = mechSubjects;
        drawScene(game,gameboard);
    elseif r == 4 && c == 4 && selected_major == comp_engineering
        next_1 = 1;
        classes = compClasses;
        gameboard(1,8) = computer;
        gameboard(2:9,2) = compSubjects;
        drawScene(game,gameboard);
    end
end

% s-mech = selected mech

title('Select a Subject to See Required Courses','Submit to Verify Schedule')
next_2 = 0;
winner = 0;
subjectNum = 1;

previousClasses = classes;
previousBoard = gameboard;

while winner == 0
    [r,c] = getMouseInput(game);
     r1 = r;
     c1 = c;
     selectedSprite = gameboard(r1,c1);
    if (r >= 2) && (r <= 10) && (c == 2)
             gameboard(10:13,4:15) = classDisplay; %clears class display
        if isequal(selectedSprite,ISE)  %ISE
                    subjectNum = 8;
                    subjectR = 11;
                    subjectC = 8;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
        elseif isequal(selectedSprite,ENGR) %ENGR
                    subjectNum = 1;
                    subjectR = 11;
                    subjectC = 6:2:10;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
        elseif isequal(selectedSprite,CHEM) %CHEM
                    subjectNum = 2;
                    subjectR = 11;
                    subjectC = 8;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
        elseif isequal(selectedSprite,STAT) %STAT
                    subjectNum = 3;
                    subjectR = 11;
                    subjectC = 8;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
        elseif isequal(selectedSprite,MATS)
                    subjectNum = 7;
                    subjectR = 11;
                    subjectC = 8;
                    gameboard(subjectR,subjectC) = classes{subjectNum}; %MAT
                    drawScene(game,gameboard);
        elseif isequal(selectedSprite,PHILO) %PHILO
                    subjectNum = 8;
                    subjectR = 11;
                    subjectC = 8;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
        elseif isequal(selectedSprite,PHYS) %PHYS
                    subjectNum = 5;
            if selected_major == mechanical_engineering
                    subjectR = 11;
                    subjectC = 7:2:9;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
            else
                    subjectR = 11;
                    subjectC = 8;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
            end
        elseif isequal(selectedSprite,ECE) %ECE
                    subjectNum = 4;
            if selected_major == mechanical_engineering
                    subjectR = 11;
                    subjectC = 8;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
            else
                    subjectR = 11;
                    subjectC = 7:2:9;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
            end
        elseif isequal(selectedSprite,MATH)  %MATH
                    subjectNum = 6;
            if selected_major == mechanical_engineering
                    subjectR = 11:2:13;
                    subjectC = 6:2:10;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
            else 
                    subjectR = 11;
                    subjectC = 5:2:11;
                    gameboard(subjectR,subjectC) = classes{subjectNum};
                    drawScene(game,gameboard);
            end
        elseif isequal(selectedSprite,MECH)  %MECH
                   subjectNum = 9;
                   subjectR = 10:1:12;
                   subjectC = 5:2:13;
                   gameboard(subjectR,subjectC) = classes{subjectNum};
                   drawScene(game,gameboard);
        elseif isequal(selectedSprite,CSE) %CSE
                   subjectNum = 7;
                   subjectR = 10:2:12;
                   subjectC = 5:2:13;
                   gameboard(subjectR,subjectC) = classes{subjectNum};
                   drawScene(game,gameboard);
        end
    elseif ismember(selectedSprite,classes{subjectNum}) %"if the selected Sprite is a class sprite"
             [r2,c2] = getMouseInput(game);
             selectedSprite_2 = gameboard(r2,c2);
        if isequal(selectedSprite_2,sort)
                 previousClasses = classes;
                 previousBoard = gameboard;
                 classes = removeClass(classes,subjectNum,selectedSprite,B); 
                 gameboard(subjectR,subjectC) = classes{subjectNum};
                 gameboard(r2,c2) = selectedSprite; %Replace the blank box with the class sprite
                 gameboard(r1,c1) = B;
                 drawScene(game,gameboard);
        end
    elseif selectedSprite == back
        if isequal(classes,previousClasses) && isequal(gameboard,previousBoard)
            next_1 = 0;
            drawScene(game,title_screen); 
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
                    classes = mechClasses;
                    gameboard(1,8) = robot;
                    gameboard(2:10,2) = mechSubjects;
                    drawScene(game,gameboard);
                elseif r == 4 && c == 4 && selected_major == comp_engineering
                    next_1 = 1;
                    classes = compClasses;
                    gameboard(1,8) = computer;
                    gameboard(2:9,2) = compSubjects;
                    drawScene(game,gameboard);
                end
            end
        else
            classes = previousClasses;
            gameboard = previousBoard;
            drawScene(game,gameboard);
        end
    elseif ismember(selectedSprite,allClasses) && ismember(selectedSprite,gameboard(2:9,8:14))
            [r2,c2] = getMouseInput(game);
            selectedSprite_2 = gameboard(r2,c2);
        if isequal(selectedSprite_2,sort) || ismember(selectedSprite_2,allClasses)
            gameboard(r1,c1) = selectedSprite_2;
            gameboard(r2,c2) = selectedSprite;
            drawScene(game,gameboard); 
        end
    elseif selectedSprite == submit && selected_major == comp_engineering
        correct = checkSchedule(gameboard, comp_ANSWER);
        x = 0;
        if correct > x
            gameboard(12, 14) = checkMark;
            winner = 1;
            subtitle('Good luck!')
            gameboard(12, 13) = grad;
        else
            gameboard(12, 14) = wrongAnswer;
            subtitle('Improper prerequisites, try again')
        end
        drawScene(game, gameboard);
    elseif selectedSprite == submit && selected_major == mechanical_engineering
        correct = checkSchedule(gameboard,mech_ANSWER);
        x = 0;
        if correct > x
            gameboard(12,14) = checkMark;
            winner = 1;
            
        else
            gameboard(12,14) = wrongAnswer;
        end
        drawScene(game,gameboard);
    end
end

function [classes] = removeClass(classes,subjectNum,selectedSprite,B)
%Purpose: Replaces the players selected class from the displayed class pool
%with a blank space so it is not displayed again.
% subject(input) = currently displayed subject/class array
%selectedSprite = class the player selected (r1,c1)
%B = what the selected class is being replaced with so that the display in
%the program runs the same (the blank sprite value)
% subject(output) = updated subject array with class removed

index = (classes{subjectNum} == selectedSprite);
disp(index)
    if any(index(:)) % (:) evaluates the array as a matrix if there is 2 rows
        classes{subjectNum}(index) = B;
    end
end






function match = checkSchedule(gameboard, answer)

    match = true; 

    for row = 2:9
        playerBoard = sort(gameboard(row, 8:14));
        answerBoard = sort(answer(row, 8:14));

        if ~isequal(playerBoard, answerBoard)
            match = false;
        end
    end
    
end


   

function match = checkSchedule(gameboard, answer)
    
    % r = 2:9;
    % c = 8:14;

   % match = isequal(ismember(gameboard(r, c), comp_ANSWER(r, c),"rows"),1*ones(8,1));
 
    % grid = gameboard;
    % answer = comp_ANSWER;
    % numRows = size(grid, 1);
    % match = true;
    % 
    % 
    % for row = 1:numRows
    %     doesContain = all(ismember(grid(row, :), answer(row, :)));
    %     match = match && doesContain;
    % end

    % use isMember() and all(). if forgot, google it. 

    
    match = true;

    for row = 2:9
        playerBoard = sort(gameboard(row, 8:14));
        answerBoard = sort(answer(row, 8:14));

        if ~isequal(playerBoard, answerBoard)
            match = false;
        end
    end
end


   
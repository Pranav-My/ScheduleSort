function [shuffledYear] = shuffleGrid(array)
    for i = 1:length(array)
        shuffledYear(i) = array(randperm(length(array)));
    end
end
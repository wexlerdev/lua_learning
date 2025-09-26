 N = 8 -- board size
 board_check_count = 0

 -- check whether position (n,c) is free from attacks
 function isplaceok (a, n, c)
     board_check_count = board_check_count + 1
     for i = 1, n - 1 do -- for each queen already placed
         if (a[i] == c) or -- same column?
         (a[i] - i == c - n) or -- same diagonal?
         (a[i] + i == c + n) then -- same diagonal?
             return false -- place can be attacked
         end
     end
     return true -- no attacks; place is OK
 end

 -- print a board
 function printsolution (a)
     for i = 1, N do -- for each row
         for j = 1, N do -- and for each column
             -- write "X" or "-" plus a space
             io.write(a[i] == j and "X" or "-", " ")
         end
         io.write("\n")
     end
     io.write("\n")
 end

 -- add to board 'a' all queens from 'n' to 'N'
 function addqueen (a, n)
     if n > N then -- all queens have been placed?
         printsolution(a)
     else -- try to place n-th queen
         for c = 1, N do
             if isplaceok(a, n, c) then
                 a[n] = c -- place n-th queen at column 'c'
                 addqueen(a, n + 1) 
             end
         end
     end
 end

-- swap helper
local function swap(a, i, j)
    a[i], a[j] = a[j], a[i]
end
-- check if a full permutation is a valid queen placement
function is_valid_board(a)
    for i = 1, #a do
        if not isplaceok(a, i, a[i]) then
            return false
        end
    end
    return true
end

-- generate all permutations of table 'a' starting at position 'n'
local function permute(a, n)
    if n > #a then
        board_check_count = board_check_count + 1
        if is_valid_board(a) then
            printsolution(a)
        end
    else
        for i = n, #a do
            swap(a, n, i)         -- put candidate at position n
            permute(a, n + 1)     -- permute the rest
            swap(a, n, i)         -- undo (backtrack)
        end
    end
end
 -- run the program
 addqueen({}, 1)
 print("backtracking approach")
 print("-------------------------------------------")
 print("number of boards checked: ", board_check_count)

 board_check_count = 0
 permute({1,2,3,4,5,6,7,8},1)
 print("brute force approach")
 print("-------------------------------------------")
 print("number of boards checked: ", board_check_count)

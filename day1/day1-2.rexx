file = 'input.txt'

lock = 50
zeroCount = 0

say 'LOCK ' lock

do while lines(file) >0
  line = linein(file)
  clicks = substr(line, 2)
  direction = substr(line, 1, 1)
  
  do while clicks > 0
    clicks = clicks - 1
    if direction == 'R' then 
      do
        lock = lock + 1
        if lock == 100 then lock = 0
        if lock == 0 then zeroCount = zeroCount +1 
      end  
    else
      do
        lock = lock - 1
        if lock == -1 then lock = 99
        if lock == 0 then zeroCount = zeroCount +1 
      end
  end
  
  
  say line 'LOCK' lock
end

say 'zeroCount' zeroCount
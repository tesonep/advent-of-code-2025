NUMERIC DIGITS 150

total = 0

file = 'input.txt'

do while lines(file)
  line = linein(file)
  size = LENGTH(line)

  max_tenths = 0
  max_tenths_pos = 0
  max_units = 0
  max_units_pos = 0

  DO i = 1 TO size - 1 BY 1
    val = SUBSTR(line, i, 1)
    if val > max_tenths then do
      max_tenths = val
      max_tenths_pos = i
    end
  END
  DO i = max_tenths_pos + 1 TO SIZE BY 1
    val = SUBSTR(line, i, 1)
    if val > max_units then do
      max_units = val
      max_units_pos = i
    end
  END
  
  val = max_tenths||max_units
  SAY max_tenths max_units val
  total = total + val
END

say 'TOTAL:' total


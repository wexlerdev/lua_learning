function volume(angle, h)
    angle = math.rad(angle)
    r = h * math.tan(angle)
    V = (1/3) * h *math.pi * (r^2)
    return V
end

print("I can compute the volume of a cone given the height and the angle up top")

io.write("Enter height and angle separated by space: ")
local h, angle = io.read("*n", "*n")   -- reads two numbers in a row

print("Height:", h, " Angle:", angle)

print("Result: ", volume(angle, h))

function fact(n)
    if n < 0 then
        return nil
    elseif n == 0 then
        return 1
    else
        return n * fact(n-1)
    end
end

print("enter a cool number")

a = io.read("*n")
print("here ya go flatface")
print(fact(a))

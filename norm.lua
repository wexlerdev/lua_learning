function randomNormal()
    r1, r2 = math.random(), math.random()
    z = math.sqrt(-2 * math.log(r1)) * math.cos(2 * math.pi * r2)
    return z
end


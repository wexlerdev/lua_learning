function insert(str1, index, str2)
    --split str1 at the index
    left = ""
    if index > 1 then
        --return first half of the string excluding char at index
        left = string.sub(str1, 1,index -1)
    end
    right = string.sub(str1, index)

    -- combine these two halfs with str2 in the middle
    return left .. str2 .. right
end

function utfinsert(str1, char_index, str2)
    -- i think i can just convert the char index to a byte index
    byte_index = utf8.offset(str1, char_index)
    return insert(str1, byte_index, str2)
end

function remove(str, index, length)
    --can construct the string as the two parts around the removed part
    left = ""
    if index > 1 then
        left = string.sub(str, 1, index - 1)
    end
    right = string.sub(str, index + length)
    return left .. right
end

function utfremove(str, index, length)
    local byte_index = utf8.offset(str, index)
    if not byte_index then
        return str  -- index out of range
    end
    
    local next_index = utf8.offset(str, index + length)
    if not next_index then
        -- slice goes until end
        return string.sub(str, 1, byte_index - 1)
    end
    
    local byte_length = next_index - byte_index
    return remove(str, byte_index, byte_length)
end

function ispali(str)
    return str == string.reverse(str)
end

function ispali_clean(str)
    cleaned = string.gsub(str, "%W", "")
    return cleaned == string.reverse(cleaned)
end

function ispali_utf8(str)
    kept = {}
    for _, cp in utf8.codes(str) do
        if cp <= 0x7F then
            --ascii letter
            ch = string.char(cp)
            if ch:match("%w") then
                kept[#kept+1] = ch
            end
            --ignore the whitespace char!
        else
            --non ascii alert!
            kept[#kept+1] = utf8.char(cp)
        end
    end

    --now lets put this shii together and compare forwards and backwards
    i, j = 1, #kept
    while i < j do
        if kept[i] ~= kept[j] then return false end
        i = i + 1; j = j - 1
    end
    return true
end

function newmap = map_add (map, key, value)

if (isKey(map, key) == 1)
    map(key) = [map(key), value];
else
    map(key) = value;
end

newmap = map;

end


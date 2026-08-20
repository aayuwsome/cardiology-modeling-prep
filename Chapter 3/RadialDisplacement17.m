statement = true;
while statement == true
    correct = false;
    while correct == false
        num = input('Enter a segment number: ');
        if(num>=1) && (num<=17)
            correct = true;
        else 
            disp('Error');
            continue
        end
    end

    file_str = "radial" + num2str(num) + ".mat";
    load(file_str);

    parts = strsplit(radial, " ");
    newRadial = str2double(parts);
    
    parts2 = strsplit(t, " ");
    time = str2double(parts2);

    plot(time, newRadial, '-b');
    xlabel('time (in milliseconds)');
    ylabel('radial displacement (in mm)')
    title("Radial Displacement of Segment " + num2str(num));
    keep_going = input('Would you like to display another plot?: ', "s");
    switch keep_going
        case 'y'
            continue
        otherwise 
            break
    end
end





# copy DIR1 DIR2: recursive copy when the first of two arguments is a directory
function copy
    if test (count $argv) -eq 2; and test -d $argv[1]
        command cp -r (string trim -r -c / -- $argv[1]) $argv[2]
    else
        command cp $argv
    end
end

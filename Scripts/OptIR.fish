set passes $argv[1]
set bench_name $argv[2]
set dot_file $argv[3]

set ir_bench_path ./Benchmarks/$bench_name/$bench_name.ll.init
set opt_ir_path ./Benchmarks/$bench_name/$bench_name.ll.opt

if not test -f $ir_bench_path
    echo "Unknown bench $bench_name(does $ir_bench_path exist?)"
    return
end

set temp (mktemp)
./llvm-loc/build/bin/opt -passes="$passes,dot-cfg" -pass-remarks-analysis=loop-vectorize $ir_bench_path 2> $temp > $opt_ir_path

cat $temp
rm $temp

if test -n $dot_file
    dot -Tkitty .$dot_file.dot
end

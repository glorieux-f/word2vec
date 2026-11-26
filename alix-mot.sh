make

# piaget,dims300,window30,iter20,negative10,alpha0.025.bin (best for now)
printf -v date '%(%m%d)T' -1
cbow=1 # -cbow 1 — nothing better seen with skip-gram 
dims=200 # default is 100, correct for default window=5
# -binary 1 — binary format is more compact
window=20 # 2 is better for synonym, default 5 is for analogy https://levyomer.wordpress.com/wp-content/uploads/2014/04/dependency-based-word-embeddings-acl-2014.pdf
sample=1e-2 # — default is 1e-2 1e-3, best, useful range is (0, 1e-5)
hs=0 # -hs 0 —  Use Hierarchical Softmax; default is 0 (not useful here) https://medium.com/@gridflowai/optimizing-word2vec-with-hierarchical-softmax-a9d46ebe545a
alpha=0.025 # Learning rate, too big promote random words; default is best, 0.025 for skip-gram and 0.025 for CBOW
iter=50 # — default 5, quite good, but less stable than more
minf=0 # — default is 5  
negative=10 # — Number of negative examples; default is 5, common values are 3 - 10 (0 = not used)
dyn=0 # -dynamic-window, 1 default word2vec, 0 full window
gramwin=2 # grammar feature has not shown advantage for models
gramwords=data/gramwords.csv # grammar feature has not shown advantage for models

for train in "$@"
do
    filebase=$(basename $train)
    filename=${filebase%.*}
    for window in 10 20
    do
        output=models/$filename"-dims$dims-win$window-minf$minf-neg$negative-sample$sample-alpha$alpha-iter$iter-dyn$dyn-gram$gramwin".bin 
        echo "$output"
        time ./word2vec -train $train -output $output -cbow $cbow -hs $hs -binary 1 -size $dims -window $window  -iter $iter -negative $negative -sample $sample -alpha $alpha -dynamic-window $dyn -min-count $minf -gramwords $gramwords -stop-window $gramwin 
    done
done

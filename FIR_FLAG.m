function [] = FIR_FLAG(LPF_FLAG,BPF_FLAG)

if contains(LPF_FLAG,'En')
    fprintf(1,'启用了平方根余弦滚降低通滤波器\n');
else
    fprintf(2,'未启用平方根余弦滚降低通滤波器\n');
end

if contains(BPF_FLAG,'En')
    fprintf(1,'启用了平方根余弦滚降带通滤波器\n');
else
    fprintf(2,'未启用平方根余弦滚降带通滤波器\n');
end

end
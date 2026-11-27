function largest_product(str, span)
    iszero(span) && return 1
    span ∉ 0:length(str) && throw(ArgumentError("span must be in the range 0:length(str)"))
    all(isdigit, str) || throw(ArgumentError("Non-digit character in str"))

    ds = [parse(Int8, c) for c in str]
    maximum(prod(ds[i:(i+span-1)]) for i in 1:(length(ds)-span+1))
end
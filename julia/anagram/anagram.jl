function detect_anagrams(subject, candidates)
    normalize = sort ∘ collect ∘ lowercase
    isanagram(candidate) = normalize(candidate) == normalize(subject) && lowercase(candidate) != lowercase(subject)

    filter(isanagram, candidates)
end

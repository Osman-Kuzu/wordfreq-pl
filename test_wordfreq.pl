use strict;
use warnings;
use utf8;
use Test::More;

require './wordfreq-pl.pl';

my $counts = count_words("Pear pear, PEAR! apple... apple? banana. !!!");
is_deeply(
    $counts,
    { pear => 3, apple => 2, banana => 1 },
    'counts words after case and edge-punctuation normalization'
);

is_deeply(
    count_words("—Élan! élAN? 42—"),
    { 'élan' => 2, '42' => 1 },
    'keeps Unicode letters and digits while trimming punctuation'
);

is_deeply(
    [sorted_lines({ pear => 3, apple => 2, banana => 2, apricot => 2 })],
    ['pear 3', 'apple 2', 'apricot 2', 'banana 2'],
    'sorts by count descending, then plain string order ascending'
);

my $empty = count_words(" \t\n... !!!\n");
is_deeply($empty, {}, 'empty and punctuation-only input has no words');
is_deeply([sorted_lines($empty)], [], 'empty counts produce no word lines');

done_testing();

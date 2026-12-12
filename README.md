# wordfreq-pl

wordfreq-pl counts normalized word occurrences in a local text file.

## What it does

It reads UTF-8 file contents, splits on whitespace, lowercases each token, strips leading and trailing characters that are not Unicode letters or digits, and skips tokens that become empty. Results are sorted by count descending and then word ascending; if no words remain it prints `wordfreq-pl: none`. Successful runs exit 0, wrong argument counts print usage to stderr and exit 2, and an unopenable file prints an error to stderr and exits 1.

## Quick start

```
perl wordfreq-pl.pl sample.txt
```

```
words 4
count 2
the 1
then 1
```

Each line shows a normalized word and its count. The program reads only the local file named on the command line.

## Tests

```
perl test_wordfreq.pl
```

Core Perl modules only.

## Roadmap

Further work is tracked in [ROADMAP.md](ROADMAP.md), including a `--top N` option to limit displayed words.

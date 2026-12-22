#!/usr/bin/env perl

use feature 'say';
use lib '.';

use Data::Dumper 'Dumper';

use File::Slurper 'read_lines';

use Text::Pipe;

# ------------------------------------------------
# Purpose: Sort the module names, assuming 4 lines per module.

my($file_name)	= $ARGV[0];
my(@lines)		= read_lines($file_name);
my($count)		= -1;

my($row, %rows);

my($pipe) = Text::Pipe -> new('List::Grep', code =>
sub
{
	$count++;

	if ( ($count % 4) == 0)
	{
		$row		= $_;
		$rows{$_}	= [];
	}
	else
	{
		push @{$rows{$row} }, $_;
	}

}); # Returns $_.

$pipe -> filter([@lines]);

for $row (sort keys %rows)
{
	say $row;
	say join("\n", @{$rows{$row} });
}

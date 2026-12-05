using System;
using System.Collections.Generic;
using System.Linq;

namespace genshinimpactcheatmenu;

public static class BuildInfo
{
public sealed record Score(string Name, int Points);

    public const string Version = "svkc-16c7dc";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IEnumerable<Score> Ranked()
        => TOPICS.Select((t, i) => new Score(t, i * 7 + 3));
}
// page-svkc-16c7dc
# 534sug

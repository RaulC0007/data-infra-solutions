use std::collections::HashMap;

#[derive(Default)]
struct TeamStats {
    mp: u32,
    w: u32,
    d: u32,
    l: u32,
    p: u32,
}

pub fn tally(match_results: &str) -> String {
    let mut teams: HashMap<&str, TeamStats> = HashMap::new();

    for line in match_results.lines() {
        let line = line.trim();
        if line.is_empty() {
            continue;
        }

        let mut parts = line.split(';');
        let (Some(home), Some(away), Some(outcome)) = (parts.next(), parts.next(), parts.next()) else {
            continue;
        };

        let home_stats = teams.entry(home).or_default();
        home_stats.mp += 1;
        match outcome {
            "win" => {
                home_stats.w += 1;
                home_stats.p += 3;
            }
            "draw" => {
                home_stats.d += 1;
                home_stats.p += 1;
            }
            "loss" => {
                home_stats.l += 1;
            }
            _ => {}
        }

        let away_stats = teams.entry(away).or_default();
        away_stats.mp += 1;
        match outcome {
            "win" => {
                away_stats.l += 1;
            }
            "draw" => {
                away_stats.d += 1;
                away_stats.p += 1;
            }
            "loss" => {
                away_stats.w += 1;
                away_stats.p += 3;
            }
            _ => {}
        }
    }

    let mut sorted_teams: Vec<(&str, &TeamStats)> = teams
        .iter()
        .map(|(&name, stats)| (name, stats))
        .collect();

    sorted_teams.sort_by(|(name_a, stats_a), (name_b, stats_b)| {
        stats_b
            .p
            .cmp(&stats_a.p)
            .then_with(|| name_a.cmp(name_b))
    });

    let mut lines = vec![
        "Team                           | MP |  W |  D |  L |  P".to_string(),
    ];

    for (name, stats) in sorted_teams {
        lines.push(format!(
            "{:<30} | {:>2} | {:>2} | {:>2} | {:>2} | {:>2}",
            name, stats.mp, stats.w, stats.d, stats.l, stats.p
        ));
    }

    lines.join("\n")
}

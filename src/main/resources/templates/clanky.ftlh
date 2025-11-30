[#ftl]

<!DOCTYPE html>
<html lang="cs">
<head>
    <meta charset="UTF-8">
    <title>Můj blog</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" type="image/png" href="/images/favicon.png">
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="page">
    <h1>Tohle je můj cestovatelský blog…</h1>
    <div class="header-sub">Tipy na výlety, dojmy z cest a menší průvodce po evropských městech.</div>
    <div class="posts">
        <br><br>
        <div class="tile hory-tile">
            <img src="/images/hory.jpeg" alt="Úvodní obrázek" class="hory-image">
        </div>
        [#list clanky as clanek]
            <div class="tile">
            <a class="title" href="/${clanek.slug?url}">
                <div style="margin-bottom:8px;">
                    <h2 style="margin:0;font-family:var(--font-serif);font-size:1.05rem;color:#07223a;">
                        ${clanek.title?no_esc}
                    </h2>
                </div>
            </a>
             <br>
                <div class="perex">${clanek.perex?no_esc}</div>
                <div class="meta">
                    <span class="author">${clanek.author}</span><br>
                    <span class="published"> • ${clanek.published?string("yyyy-MM-dd")!""}</span>
                </div>
            <br>
            </div>
        [/#list]
    </div>
</div>
</body>
</html>

[#ftl]

<!DOCTYPE html>
<html lang="cs">
<head>
    <meta charset="UTF-8">
    <title>Můj blog</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" type="image/png" href="/images/favicon.png">
    <link rel="stylesheet" href="/static.css/style.css">
</head>
<body>
<div class="page">
    <h1>Tohle je můj cestovatelský blog…</h1>
    <div class="header-sub">Tipy na výlety, dojmy z cest a menší průvodce po evropských městech.</div>
    <div class="posts">
        <br><br>
    [#list clanky as clanek]
        <a class="tile" href="/${clanek.slug?url}">${clanek.title?no_esc}</a>
        <br>
            <div class="perex">${clanek.perex?no_esc}</div>
            <div class="meta">
                <span class="author">${clanek.author}</span><br>
                <span class="published"> • ${clanek.published?string("yyyy-MM-dd")!""}</span>
            </div>
        <br>
    [/#list]
    </div>
</div>
</body>
</html>

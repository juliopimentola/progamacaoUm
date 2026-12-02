
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp"/>

<style>
:root {
    --black: #171113;
    --wine: #571f32;
    --wine-dark: #30151f;
    --gold: #c49a62;
    --cream: #f3e8d9;
}

.home {
    background: var(--black);
    color: #fffaf5;
    font-family: 'Poppins', sans-serif;
}

.home * {
    box-sizing: border-box;
}

.home a {
    text-decoration: none;
}

.home .hero {
    min-height: 650px;
    display: flex;
    align-items: center;
    padding: 100px 10%;
    background:
        linear-gradient(90deg, rgba(20,12,15,.95), rgba(20,12,15,.35)),
        url('https://images.unsplash.com/photo-1442512595331-e89e73853f31?auto=format&fit=crop&w=2000&q=90');
    background-position: center;
    background-size: cover;
}

.home .hero-content {
    max-width: 650px;
}

.home .subtitle {
    color: var(--gold);
    letter-spacing: 4px;
    font-size: 12px;
}

.home .hero h1 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(45px, 7vw, 82px);
    line-height: 1.1;
    margin: 25px 0;
}

.home .hero h1 span {
    color: var(--gold);
    font-style: italic;
}

.home .hero p {
    color: #e4d7d1;
    line-height: 1.9;
    font-size: 14px;
    max-width: 480px;
    margin-bottom: 30px;
}

.home .btn-home {
    display: inline-block;
    background: var(--gold);
    color: #171113;
    padding: 15px 28px;
    font-size: 12px;
    font-weight: bold;
    letter-spacing: 1px;
    border-radius: 3px;
    transition: .3s;
}

.home .btn-home:hover {
    background: var(--cream);
    color: #171113;
    transform: translateY(-3px);
}

.home section {
    padding: 85px 9%;
}

.home .section-title {
    text-align: center;
    margin-bottom: 45px;
}

.home .section-title small {
    color: var(--gold);
    letter-spacing: 4px;
}

.home .section-title h2 {
    font-family: 'Playfair Display', serif;
    font-size: 40px;
    margin: 12px 0;
}

.home .section-title p {
    color: #b9a9a3;
    font-size: 13px;
}

.home .about {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 55px;
    align-items: center;
    background: var(--wine-dark);
}

.home .about img {
    width: 100%;
    height: 420px;
    object-fit: cover;
    border-radius: 5px;
}

.home .about h2 {
    font-family: 'Playfair Display', serif;
    font-size: 40px;
    margin: 20px 0;
}

.home .about h2 span {
    color: var(--gold);
    font-style: italic;
}

.home .about p {
    color: #d1c0ba;
    font-size: 14px;
    line-height: 2;
    margin-bottom: 20px;
}

.home .menu-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
}

.home .menu-card {
    background: #241a1e;
    border: 1px solid rgba(196,154,98,.2);
    transition: .3s;
    overflow: hidden;
}

.home .menu-card:hover {
    transform: translateY(-7px);
    border-color: var(--gold);
}

.home .menu-card img {
    width: 100%;
    height: 220px;
    object-fit: cover;
}

.home .menu-info {
    padding: 22px;
}

.home .menu-info h3 {
    font-family: 'Playfair Display', serif;
    font-size: 22px;
    margin: 0 0 12px;
}

.home .menu-info p {
    font-size: 12px;
    color: #b9aaa5;
    line-height: 1.8;
}

.home .price {
    color: var(--gold);
    display: block;
    margin-top: 15px;
    font-size: 13px;
}

.home .phrase {
    background:
        linear-gradient(rgba(35,15,24,.85), rgba(35,15,24,.85)),
        url('https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1600&q=85') center/cover;
    text-align: center;
    padding: 110px 20px;
}

.home .phrase h2 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(30px, 5vw, 52px);
    color: var(--gold);
    font-style: italic;
}

.home .phrase p {
    color: var(--cream);
    font-size: 14px;
    margin-top: 20px;
}

.home .gallery {
    background: var(--wine-dark);
}

.home .gallery-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 15px;
}

.home .gallery-grid img {
    width: 100%;
    height: 260px;
    object-fit: cover;
    transition: .3s;
}

.home .gallery-grid img:hover {
    transform: scale(1.02);
}

.home .contact {
    text-align: center;
    background: var(--black);
}

.home .contact h2 {
    font-family: 'Playfair Display', serif;
    font-size: 40px;
    margin: 20px 0;
}

.home .contact p {
    color: #b9aaa5;
    font-size: 14px;
    line-height: 2;
    margin-bottom: 30px;
}

@media(max-width: 850px) {
    .home .about {
        grid-template-columns: 1fr;
    }

    .home .menu-grid {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media(max-width: 550px) {
    .home section {
        padding: 60px 6%;
    }

    .home .menu-grid,
    .home .gallery-grid {
        grid-template-columns: 1fr;
    }

    .home .hero {
        min-height: 600px;
        padding: 100px 7%;
    }

    .home .section-title h2 {
        font-size: 32px;
    }
}
</style>

<div class="home">

    <!-- BANNER PRINCIPAL -->
    <section class="hero">
        <div class="hero-content">

            <div class="subtitle">
                CAFETERIA • SABORES • EXPERIÊNCIAS
            </div>

            <h1>
                Uma Dose de <span>Prazer</span>
            </h1>

            <p>
                Não é só café. É uma tentação em cada dose.
                Descubra sabores irresistíveis, doces especiais
                e momentos feitos para despertar seus sentidos.
            </p>

            <a href="#cardapio" class="btn-home">
                DESCUBRA NOSSO CARDÁPIO
            </a>

        </div>
    </section>

    <!-- SOBRE A CAFETERIA -->
    <section class="about" id="sobre">

        <img
            src="https://images.unsplash.com/photo-1442512595331-e89e73853f31?auto=format&fit=crop&w=1000&q=85"
            alt="Café especial">

        <div>

            <small class="subtitle">NOSSA ESSÊNCIA</small>

            <h2>
                Mais que café, uma
                <span>experiência.</span>
            </h2>

            <p>
                A Uma Dose de Prazer nasceu para transformar
                pequenas pausas em grandes momentos.
                Unimos cafés especiais, sobremesas artesanais
                e um ambiente sofisticado para proporcionar
                experiências inesquecíveis.
            </p>

            <p>
                Cada detalhe é pensado para você aproveitar
                o momento, apreciar os sabores e sempre
                querer voltar para mais uma dose.
            </p>

            <a href="#cardapio" class="btn-home">
                CONHEÇA NOSSOS SABORES
            </a>

        </div>

    </section>

    <!-- CARDÁPIO -->
    <section id="cardapio">

        <div class="section-title">

            <small>UMA EXPERIÊNCIA IRRESISTÍVEL</small>

            <h2>Nossos desejos favoritos</h2>

            <p>
                Escolha sua próxima tentação.
            </p>

        </div>

        <div class="menu-grid">

            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=700&q=85"
                     alt="Cappuccino">

                <div class="menu-info">
                    <h3>Cappuccino Especial</h3>
                    <p>Café intenso, leite cremoso e uma espuma irresistível.</p>
                    <span class="price">Consulte o cardápio</span>
                </div>
            </div>

            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=700&q=85"
                     alt="Café gelado">

                <div class="menu-info">
                    <h3>Iced Coffee</h3>
                    <p>Uma combinação refrescante para despertar seus sentidos.</p>
                    <span class="price">Consulte o cardápio</span>
                </div>
            </div>

            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=700&q=85"
                     alt="Brownie">

                <div class="menu-info">
                    <h3>Brownie Tentação</h3>
                    <p>Chocolate intenso, textura macia e muito sabor.</p>
                    <span class="price">Consulte o cardápio</span>
                </div>
            </div>

            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=700&q=85"
                     alt="Bolo">

                <div class="menu-info">
                    <h3>Bolo dos Desejos</h3>
                    <p>Uma sobremesa especial para adoçar seu momento.</p>
                    <span class="price">Consulte o cardápio</span>
                </div>
            </div>

            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1551024506-0bccd828d307?auto=format&fit=crop&w=700&q=85"
                     alt="Donuts">

                <div class="menu-info">
                    <h3>Doce Pecado</h3>
                    <p>Uma delícia artesanal difícil de resistir.</p>
                    <span class="price">Consulte o cardápio</span>
                </div>
            </div>

            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=700&q=85"
                     alt="Café expresso">

                <div class="menu-info">
                    <h3>Expresso Perfeito</h3>
                    <p>O sabor marcante do café em sua melhor versão.</p>
                    <span class="price">Consulte o cardápio</span>
                </div>
            </div>

        </div>

    </section>

    <!-- FRASE DE DESTAQUE -->
    <section class="phrase">

        <h2>
            Uma tentação chamada felicidade.
        </h2>

        <p>
            Experimente, apaixone-se e volte para mais uma dose.
        </p>

    </section>

    <!-- GALERIA -->
    <section class="gallery" id="galeria">

        <div class="section-title">

            <small>NOSSO UNIVERSO</small>

            <h2>Momentos especiais</h2>

            <p>
                Um pouco do prazer que espera por você.
            </p>

        </div>

        <div class="gallery-grid">

            <img src="https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=700&q=85"
                 alt="Café servido">

            <img src="https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?auto=format&fit=crop&w=700&q=85"
                 alt="Ambiente da cafeteria">

            <img src="https://images.unsplash.com/photo-1554118811-1e0d58224f24?auto=format&fit=crop&w=700&q=85"
                 alt="Cafeteria aconchegante">

        </div>

    </section>

    <!-- CONTATO -->
    <section class="contact" id="contato">

        <small class="subtitle">
            SUA PRÓXIMA DOSE ESPERA POR VOCÊ
        </small>

        <h2>
            Venha sentir esse prazer.
        </h2>

        <p>
            Estamos esperando por você para compartilhar
            bons momentos e sabores inesquecíveis.
        </p>

        <a href="https://www.instagram.com/"
           target="_blank"
           rel="noopener noreferrer"
           class="btn-home">
            SIGA NOSSO INSTAGRAM
        </a>

    </section>

</div>

<jsp:include page="footer.jsp"/>

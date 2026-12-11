import { Link } from "react-router-dom";

export default function HomePage() {
  return (
    <div className="home-page">
      <div className="hero-section">
        <div className="hero-copy">
          <span className="hero-eyebrow">TƯƠI MỖI NGÀY · NGON TỪ NGỤM ĐẦU</span>
          <h1>Một chút mát lành, cả ngày vui</h1>
          <p>Trà sữa, trà trái cây, cà phê và nước ép được pha mới theo món bạn thích.</p>
          <Link to="/products" className="btn-hero">
            Khám phá thực đơn <span aria-hidden="true">→</span>
          </Link>
          <div className="hero-note"><span>✦</span> Pha mới khi bạn đặt</div>
        </div>
        <div className="hero-art" aria-hidden="true">
          <div className="hero-sun" />
          <div className="hero-drink">🥤</div>
          <span className="hero-fruit fruit-one">🍊</span>
          <span className="hero-fruit fruit-two">🍋</span>
          <span className="hero-sparkle sparkle-one">✦</span>
          <span className="hero-sparkle sparkle-two">✦</span>
          <div className="hero-art-label">Tươi ngon<br />mỗi ngày</div>
        </div>
      </div>

      <div className="home-section-heading">
        <div><span className="section-kicker">GÓC NHỎ CỦA BẠN</span><h2>Chọn vị yêu thích</h2></div>
        <Link to="/products" className="see-menu-link">Xem tất cả món <span aria-hidden="true">→</span></Link>
      </div>
      <div className="features-section">
        <div className="feature-item">
          <div className="feature-icon feature-milk">🧋</div>
          <h3>Trà sữa</h3>
          <p>Béo thơm, thêm topping tùy thích.</p>
        </div>
        <div className="feature-item">
          <div className="feature-icon feature-fruit">🍓</div>
          <h3>Trà trái cây</h3>
          <p>Chua ngọt dịu nhẹ, mát lành dễ uống.</p>
        </div>
        <div className="feature-item">
          <div className="feature-icon feature-juice">🍹</div>
          <h3>Nước ép & đá xay</h3>
          <p>Đậm vị trái cây, giải nhiệt tức thì.</p>
        </div>
      </div>
    </div>
  );
}

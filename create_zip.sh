#!/usr/bin/env bash
set -euo pipefail

ROOT="yemen-electronics-store"
ZIPNAME="${ROOT}.zip"

# نظف إن وجد
rm -rf "$ROOT" "$ZIPNAME"

# أنشئ بنية المجلدات
mkdir -p "$ROOT"/{pages/api,components,context,lib,styles,public/images}

# package.json
cat > "$ROOT/package.json" <<'EOF'
{
  "name": "yemen-electronics-store",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev -p 3000",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  },
  "dependencies": {
    "next": "14.3.1",
    "react": "18.2.0",
    "react-dom": "18.2.0",
    "stripe": "^12.16.0"
  },
  "devDependencies": {
    "typescript": "^5.1.6",
    "tailwindcss": "^4.4.0",
    "postcss": "^8.4.27",
    "autoprefixer": "^10.4.14"
  }
}
EOF

# next.config.js
cat > "$ROOT/next.config.js" <<'EOF'
/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  internationalizedRouting: false
}

module.exports = nextConfig
EOF

# tailwind.config.js
cat > "$ROOT/tailwind.config.js" <<'EOF'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./pages/**/*.{js,ts,jsx,tsx}",
    "./components/**/*.{js,ts,jsx,tsx}"
  ],
  theme: {
    extend: {}
  },
  plugins: []
}
EOF

# postcss.config.js
cat > "$ROOT/postcss.config.js" <<'EOF'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {}
  }
}
EOF

# tsconfig.json
cat > "$ROOT/tsconfig.json" <<'EOF'
{
  "compilerOptions": {
    "target": "ES2020",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": false,
    "skipLibCheck": true,
    "strict": true,
    "forceConsistentCasingInFileNames": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "ESNext",
    "moduleResolution": "Node",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "react-jsx",
    "incremental": true
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx"],
  "exclude": ["node_modules"]
}
EOF

# styles/globals.css
cat > "$ROOT/styles/globals.css" <<'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;

/* Force RTL layout for the demo (we also set dir in _document) */
html, body, #__next {
  height: 100%;
}

/* Simple container */
.container {
  @apply mx-auto px-4;
}
EOF

# pages/_app.tsx
mkdir -p "$ROOT/pages"
cat > "$ROOT/pages/_app.tsx" <<'EOF'
import "../styles/globals.css";
import type { AppProps } from "next/app";
import { CartProvider } from "../context/CartContext";

export default function App({ Component, pageProps }: AppProps) {
  return (
    <CartProvider>
      <Component {...pageProps} />
    </CartProvider>
  );
}
EOF

# pages/_document.tsx
cat > "$ROOT/pages/_document.tsx" <<'EOF'
import Document, { Html, Head, Main, NextScript } from "next/document";

class MyDocument extends Document {
  render() {
    return (
      <Html lang="ar" dir="rtl">
        <Head />
        <body>
          <Main />
          <NextScript />
        </body>
      </Html>
    );
  }
}

export default MyDocument;
EOF

# lib/products.json
cat > "$ROOT/lib/products.json" <<'EOF'
[
  {
    "id": "p1",
    "slug": "smartphone-x100",
    "title": "هاتف ذكي X100",
    "price": 199.99,
    "currency": "USD",
    "description": "هاتف ذكي بمواصفات متوسطة مع كاميرا مزدوجة وشاشة 6.5 بوصة.",
    "image": "/images/phone1.jpg",
    "stock": 25
  },
  {
    "id": "p2",
    "slug": "laptop-lite-14",
    "title": "لابتوب Lite 14",
    "price": 399.99,
    "currency": "USD",
    "description": "لابتوب خفيف الوزن بشاشة 14 بوصة ومعالج حديث.",
    "image": "/images/laptop1.jpg",
    "stock": 10
  },
  {
    "id": "p3",
    "slug": "headphones-pro",
    "title": "سماعات Pro",
    "price": 59.99,
    "currency": "USD",
    "description": "سماعات رأس لاسلكية بعزل ضوضاء ومجموعة ألوان.",
    "image": "/images/headphones.jpg",
    "stock": 50
  },
  {
    "id": "p4",
    "slug": "smartwatch-2",
    "title": "ساعة ذكية 2",
    "price": 129.99,
    "currency": "USD",
    "description": "ساعة ذكية للياقة البدنية ومتابعة الرسائل والمكالمات.",
    "image": "/images/watch.jpg",
    "stock": 30
  },
  {
    "id": "p5",
    "slug": "tablet-max-10",
    "title": "تابلت Max 10",
    "price": 249.99,
    "currency": "USD",
    "description": "تابلت بشاشة 10 بوصة مثالي للقراءة ومشاهدة الفيديو.",
    "image": "/images/tablet.jpg",
    "stock": 15
  },
  {
    "id": "p6",
    "slug": "powerbank-20000",
    "title": "باوربانك 20000mAh",
    "price": 29.99,
    "currency": "USD",
    "description": "شحن سريع وسعة كبيرة مناسبة للسفر.",
    "image": "/images/powerbank.jpg",
    "stock": 100
  },
  {
    "id": "p7",
    "slug": "camera-4k",
    "title": "كاميرا 4K",
    "price": 549.99,
    "currency": "USD",
    "description": "كاميرا فيديو بدقة 4K لتسجيل احترافي.",
    "image": "/images/camera.jpg",
    "stock": 5
  },
  {
    "id": "p8",
    "slug": "earbuds-true",
    "title": "سماعات أذن True",
    "price": 39.99,
    "currency": "USD",
    "description": "سماعات لاسلكية صغيرة مع زمن تشغيل طويل.",
    "image": "/images/earbuds.jpg",
    "stock": 120
  },
  {
    "id": "p9",
    "slug": "keyboard-mech",
    "title": "كيبورد ميكانيكي",
    "price": 89.99,
    "currency": "USD",
    "description": "كيبورد ميكانيكي بإضاءات قابلة للتخصيص.",
    "image": "/images/keyboard.jpg",
    "stock": 40
  },
  {
    "id": "p10",
    "slug": "mouse-wireless",
    "title": "ماوس لاسلكي",
    "price": 24.99,
    "currency": "USD",
    "description": "ماوس لاسلكي بدقة عالية وعمر بطارية ممتاز.",
    "image": "/images/mouse.jpg",
    "stock": 80
  }
]
EOF

# components/Navbar.tsx
mkdir -p "$ROOT/components"
cat > "$ROOT/components/Navbar.tsx" <<'EOF'
import Link from "next/link";

export default function Navbar() {
  return (
    <nav className="bg-white shadow p-4">
      <div className="container flex items-center justify-between">
        <Link href="/">
          <a className="text-xl font-bold">متجر الإلكترونيات</a>
        </Link>
        <div>
          <Link href="/cart">
            <a className="px-3 py-2 bg-blue-600 text-white rounded">سلة التسوق</a>
          </Link>
        </div>
      </div>
    </nav>
  );
}
EOF

# components/ProductCard.tsx
cat > "$ROOT/components/ProductCard.tsx" <<'EOF'
import Link from "next/link";

type Product = {
  id: string;
  slug: string;
  title: string;
  price: number;
  image: string;
};

export default function ProductCard({ product }: { product: Product }) {
  return (
    <div className="border rounded p-3 flex flex-col">
      <img src={product.image} alt={product.title} className="h-48 object-cover mb-3 rounded" />
      <h3 className="font-semibold text-lg mb-1">{product.title}</h3>
      <div className="mt-auto flex items-center justify-between">
        <span className="text-gray-700 font-medium">${product.price}</span>
        <Link href={`/products/${product.slug}`}>
          <a className="px-3 py-1 bg-green-600 text-white rounded">عرض</a>
        </Link>
      </div>
    </div>
  );
}
EOF

# context/CartContext.tsx
mkdir -p "$ROOT/context"
cat > "$ROOT/context/CartContext.tsx" <<'EOF'
"use client";
import React, { createContext, useContext, useEffect, useState } from "react";

type CartItem = {
  id: string;
  title: string;
  price: number;
  quantity: number;
};

type CartContextType = {
  items: CartItem[];
  add: (item: CartItem) => void;
  remove: (id: string) => void;
  clear: () => void;
  total: () => number;
};

const CartContext = createContext<CartContextType | undefined>(undefined);

export const CartProvider = ({ children }: { children: React.ReactNode }) => {
  const [items, setItems] = useState<CartItem[]>([]);

  useEffect(() => {
    const raw = localStorage.getItem("cart");
    if (raw) setItems(JSON.parse(raw));
  }, []);

  useEffect(() => {
    localStorage.setItem("cart", JSON.stringify(items));
  }, [items]);

  const add = (item: CartItem) => {
    setItems((prev) => {
      const exists = prev.find((p) => p.id === item.id);
      if (exists) {
        return prev.map((p) => (p.id === item.id ? { ...p, quantity: p.quantity + item.quantity } : p));
      }
      return [...prev, item];
    });
  };

  const remove = (id: string) => {
    setItems((prev) => prev.filter((p) => p.id !== id));
  };

  const clear = () => setItems([]);

  const total = () => items.reduce((s, it) => s + it.price * it.quantity, 0);

  return <CartContext.Provider value={{ items, add, remove, clear, total }}>{children}</CartContext.Provider>;
};

export const useCart = () => {
  const ctx = useContext(CartContext);
  if (!ctx) throw new Error("useCart must be used within CartProvider");
  return ctx;
};
EOF

# pages/index.tsx
cat > "$ROOT/pages/index.tsx" <<'EOF'
import Navbar from "../components/Navbar";
import ProductCard from "../components/ProductCard";
import products from "../lib/products.json";

export default function Home() {
  return (
    <div>
      <Navbar />
      <main className="container py-6">
        <h1 className="text-2xl mb-4 font-bold">أحدث المنتجات</h1>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          {products.map((p) => (
            <ProductCard key={p.id} product={p} />
          ))}
        </div>
      </main>
    </div>
  );
}
EOF

# pages/products/[slug].tsx
mkdir -p "$ROOT/pages/products"
cat > "$ROOT/pages/products/[slug].tsx" <<'EOF'
import { useRouter } from "next/router";
import products from "../../lib/products.json";
import Navbar from "../../components/Navbar";
import { useCart } from "../../context/CartContext";
import { useState } from "react";

export default function ProductPage() {
  const router = useRouter();
  const { slug } = router.query;
  const product = products.find((p) => p.slug === slug);
  const { add } = useCart();
  const [qty, setQty] = useState(1);

  if (!product) return <div><Navbar /><div className="container py-8">المنتج غير موجود</div></div>;

  const addToCart = () => {
    add({ id: product.id, title: product.title, price: product.price, quantity: qty });
    alert("تمت الإضافة إلى السلة");
  };

  const buyNow = async () => {
    const res = await fetch("/api/checkout", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        items: [{ id: product.id, title: product.title, price: product.price, quantity: qty }]
      })
    });
    const data = await res.json();
    if (data.url) {
      window.location.href = data.url;
    } else {
      alert("حدث خطأ أثناء التحويل إلى الدفع");
    }
  };

  return (
    <div>
      <Navbar />
      <main className="container py-6">
        <div className="grid md:grid-cols-2 gap-6">
          <img src={product.image} alt={product.title} className="w-full h-96 object-cover rounded" />
          <div>
            <h1 className="text-2xl font-bold mb-2">{product.title}</h1>
            <p className="text-gray-700 mb-4">{product.description}</p>
            <div className="text-xl font-semibold mb-4">${product.price}</div>
            <div className="flex items-center gap-2 mb-4">
              <label>الكمية:</label>
              <input type="number" min={1} value={qty} onChange={(e) => setQty(Number(e.target.value))} className="w-20 border rounded p-1" />
            </div>
            <div className="flex gap-3">
              <button onClick={addToCart} className="px-4 py-2 bg-blue-600 text-white rounded">أضف إلى السلة</button>
              <button onClick={buyNow} className="px-4 py-2 bg-green-600 text-white rounded">اشتر الآن</button>
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}
EOF

# pages/api/checkout.ts
cat > "$ROOT/pages/api/checkout.ts" <<'EOF'
import type { NextApiRequest, NextApiResponse } from "next";

const stripeSecret = process.env.STRIPE_SECRET_KEY || "";

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
  if (req.method !== "POST") return res.status(405).json({ error: "Method not allowed" });

  if (!stripeSecret) {
    return res.status(500).json({ error: "Stripe secret key is not configured in environment." });
  }

  const Stripe = require("stripe");
  const stripe = new Stripe(stripeSecret, { apiVersion: "2024-11-15" });

  try {
    const { items } = req.body as { items: Array<{ title: string; price: number; quantity: number }> };

    const line_items = items.map((it) => ({
      price_data: {
        currency: "usd",
        product_data: {
          name: it.title
        },
        unit_amount: Math.round(it.price * 100)
      },
      quantity: it.quantity
    }));

    const session = await stripe.checkout.sessions.create({
      payment_method_types: ["card"],
      line_items,
      mode: "payment",
      success_url: `${process.env.NEXT_PUBLIC_BASE_URL || "http://localhost:3000"}/?success=1`,
      cancel_url: `${process.env.NEXT_PUBLIC_BASE_URL || "http://localhost:3000"}/?canceled=1`
    });

    res.status(200).json({ url: session.url });
  } catch (err: any) {
    console.error(err);
    res.status(500).json({ error: err.message || "خطأ في الخادم" });
  }
}
EOF

# .gitignore
cat > "$ROOT/.gitignore" <<'EOF'
# Node
node_modules/
npm-debug.log*
yarn-error.log

# Next.js
.next/
out/

# Environment
.env.local
.env.*.local

# Editor
.vscode/
.idea/
.DS_Store

# Logs
logs/
*.log
EOF

# .env.local.example
cat > "$ROOT/.env.local.example" <<'EOF'
NEXT_PUBLIC_BASE_URL=http://localhost:3000
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_YOUR_PUBLISHABLE_KEY_HERE
# لا تضع المفتاح السري هنا، المستخدم يضعه محلياً
# STRIPE_SECRET_KEY=sk_test_YOUR_SECRET_KEY_HERE
EOF

# README.md
cat > "$ROOT/README.md" <<'EOF'
# متجر إلكترونيات (نسخة تجريبية)

مبدأي وسريع التشغيل: Next.js + TypeScript + Tailwind + Stripe Checkout.

## المتطلبات
- Node.js v16+
- حساب Stripe (لمفاتيح الاختبار) — أو استخدم مفاتيح الاختبار.

## إعداد متغيرات البيئة
انسخ `.env.local.example` إلى `.env.local` وضع القيم المناسبة:

const STORE_KEY = "blooming_beauty_store_v1";
const CART_KEY = "blooming_beauty_cart_v1";

const svgImg = (text, c1, c2) =>
  `data:image/svg+xml;charset=UTF-8,${encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" width="900" height="700"><defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop stop-color="${c1}"/><stop offset="1" stop-color="${c2}"/></linearGradient></defs><rect width="100%" height="100%" fill="url(#g)"/><circle cx="720" cy="110" r="160" fill="white" opacity=".12"/><circle cx="150" cy="610" r="230" fill="white" opacity=".08"/><text x="50%" y="52%" text-anchor="middle" dominant-baseline="middle" fill="white" font-family="Arial" font-size="76" font-weight="700">${text}</text></svg>`)}`;

const defaultStore = {
  settings:{
    nameAr:"Blooming Beauty", nameEn:"Blooming Beauty", nameKu:"Blooming Beauty",
    taglineAr:"منتجات العناية بالبشرة", taglineEn:"For Skincare Products", taglineKu:"بەرهەمەکانی چاودێری پێست",
    aboutAr:"متجر Blooming Beauty يوفر مجموعة مختارة من منتجات العناية بالبشرة مع طلب سريع وسهل عبر واتساب.",
    aboutEn:"Blooming Beauty offers a curated collection of skincare products with fast and easy WhatsApp ordering.",
    aboutKu:"فرۆشگای Blooming Beauty کۆمەڵەیەکی هەڵبژێردراو لە بەرهەمەکانی چاودێری پێست پێشکەش دەکات، لەگەڵ داواکاریی خێرا و ئاسان لە ڕێگەی واتساپ.",
    whatsapp:"9647514046506", currencyAr:"د.ع", currencyEn:"IQD", currencyKu:"د.ع",
    primary:"#596077", accent:"#8f96aa", bg:"#f7f8fb",
    logoText:"B", showAds:true, showAbout:true,
    showLanguages:true, showHeader:true, showWhatsAppTop:true, showSearch:true, showCategories:true, showCart:true,
    offersTitleAr:"عروض مميزة", offersTitleEn:"Featured Offers", offersTitleKu:"ئۆفەری تایبەت",
    productsTitleAr:"المنتجات", productsTitleEn:"Products", productsTitleKu:"بەرهەمەکان",
    aboutTitleAr:"من نحن", aboutTitleEn:"About Us", aboutTitleKu:"دەربارەی ئێمە",
    searchPlaceholderAr:"ابحث عن منتج", searchPlaceholderEn:"Search products", searchPlaceholderKu:"گەڕان بۆ بەرهەم",
    whatsappLabelAr:"واتساب", whatsappLabelEn:"WhatsApp", whatsappLabelKu:"واتساپ",
    fontFamily:"Tahoma", pageWidth:1120, cardRadius:22, productColumnsDesktop:4, productColumnsMobile:2,
    heroNameSize:34, taglineSize:16, sectionTitleSize:22, productNameSize:16,
    adHeight:230, sectionGap:32, backgroundImage:"", backgroundFit:"cover",
    sectionOrder:["ads","products","about"]
  },
  categories:[
    {id:"all",nameAr:"الكل",nameEn:"All",nameKu:"هەموو",visible:true,sort:0},
    {id:"skincare",nameAr:"العناية بالبشرة",nameEn:"Skincare",nameKu:"چاودێری پێست",visible:true,sort:1},
    {id:"haircare",nameAr:"العناية بالشعر",nameEn:"Hair Care",nameKu:"چاودێری قژ",visible:true,sort:2},
    {id:"bodycare",nameAr:"العناية بالجسم",nameEn:"Body Care",nameKu:"چاودێری جەستە",visible:true,sort:3},
    {id:"gifts",nameAr:"هدايا",nameEn:"Gifts",nameKu:"دیارییەکان",visible:true,sort:4}
  ],
  products:[],
  ads:[]
};

function loadStore(){
  try{
    const saved=JSON.parse(localStorage.getItem(STORE_KEY));
    if(saved && saved.settings && saved.products) {
      if (saved.settings.primary === "#7c3aed" && saved.settings.bg === "#0d0718") {
        saved.settings.primary = "#596077";
        saved.settings.accent = "#8f96aa";
        saved.settings.bg = "#f7f8fb";
      }
      saved.settings = Object.assign({}, defaultStore.settings, saved.settings || {});
      if (!Array.isArray(saved.settings.sectionOrder)) saved.settings.sectionOrder=["ads","products","about"];
      localStorage.setItem(STORE_KEY, JSON.stringify(saved));
      return saved;
    }
  }catch(e){}
  localStorage.setItem(STORE_KEY,JSON.stringify(defaultStore));
  return JSON.parse(JSON.stringify(defaultStore));
}
function saveStore(data){
  try{
    localStorage.setItem(STORE_KEY,JSON.stringify(data));
    return {ok:true};
  }catch(error){
    console.error("Blooming Beauty save failed",error);
    return {ok:false,error};
  }
}
function loadCart(){
  try{
    const data=JSON.parse(localStorage.getItem(CART_KEY));
    return Array.isArray(data)?data:[];
  }catch(e){return[]}
}
function saveCart(data){
  try{localStorage.setItem(CART_KEY,JSON.stringify(data));return true}
  catch(error){console.error("Blooming Beauty cart save failed",error);return false}
}

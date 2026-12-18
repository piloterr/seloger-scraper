<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="SeLoger Scraper API by Piloterr – scrape SeLoger data as JSON" width="100%"></a>
</p>

# SeLoger Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr SeLoger Scraper API** lets you extract public data from SeLoger as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **SeLoger Agency API** — Retrieve detailed profile information for a SeLoger real estate agency including contact details, ratings, reviews, and address.
- **SeLoger Agency Rent API** — Retrieve paginated rental listings published by a SeLoger agency from its agency ID, profile URL or legacy numeric ID.
- **SeLoger Agency Sale API** — Retrieve paginated for-sale listings published by a SeLoger agency from its agency ID, profile URL or legacy numeric ID.
- **SeLoger Property API** — Efficiently extract detailed data from a SeLoger real estate listing including agency info, pricing, photos, description, and property criteria.
- **SeLoger Search API** — Efficiently extract real estate listings from SeLoger search pages for market insights, property management, and investment analysis.

Use it for property price monitoring, market analytics, investment sourcing or rental yield models.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [SeLoger Agency API](#seloger-agency-api) | `/v2/seloger/agency` | 300 | Retrieve detailed profile information for a SeLoger real estate agency including contact details, ratings, reviews, and address. |
| [SeLoger Agency Rent API](#seloger-agency-rent-api) | `/v2/seloger/agency/rent` | 300 | Retrieve paginated rental listings published by a SeLoger agency from its agency ID, profile URL or legacy numeric ID. |
| [SeLoger Agency Sale API](#seloger-agency-sale-api) | `/v2/seloger/agency/sale` | 300 | Retrieve paginated for-sale listings published by a SeLoger agency from its agency ID, profile URL or legacy numeric ID. |
| [SeLoger Property API](#seloger-property-api) | `/v2/seloger/property` | 300 | Efficiently extract detailed data from a SeLoger real estate listing including agency info, pricing, photos, description, and property criteria. |
| [SeLoger Search API](#seloger-search-api) | `/v2/seloger/search` | 300 | Efficiently extract real estate listings from SeLoger search pages for market insights, property management, and investment analysis. |

## Table of contents

- [How it works](#how-it-works)
- [SeLoger Agency API](#seloger-agency-api)
- [SeLoger Agency Rent API](#seloger-agency-rent-api)
- [SeLoger Agency Sale API](#seloger-agency-sale-api)
- [SeLoger Property API](#seloger-property-api)
- [SeLoger Search API](#seloger-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## SeLoger Agency API

Retrieve detailed profile information for a SeLoger real estate agency including contact details, ratings, reviews, and address.

`GET | POST https://api.piloterr.com/v2/seloger/agency` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A SeLoger agency profile URL (for example `provider.profile_url` from a search result), a SeLoger agency ID or a legacy numeric agency ID. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/seloger/agency",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "M4CABaoTPq6s1B6LAoxZ5n",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SelogerAgency = {
  id?: string;
  url?: string;
  logo?: {
    alt?: unknown;
    src?: string;
  };
  name?: string;
  email?: string;
  siren?: string;
  siret?: string;
  rating?: {
    value?: number;
    reviews_count?: number;
  };
  address?: {
    city?: string;
    street?: string;
    country?: string;
    latitude?: number;
    zip_code?: string;
    longitude?: number;
  };
  network?: unknown;
  reviews?: {
    count?: number;
    result?: {
      id?: string;
      date?: string;
      text?: string;
      origin?: string;
      rating?: number;
      language?: string;
      reviewer_name?: string;
    }[];
  };
  website?: string;
  services?: unknown[];
  languages?: unknown;
  legal_form?: string;
  legal_name?: string;
  profile_id?: string;
  properties?: {
    id?: string;
    latitude?: number;
    longitude?: number;
  }[];
  sold_count?: number;
  phone_number?: string;
  team_members?: {
    name?: string;
    role?: string;
    picture?: string;
  }[];
  mobile_number?: unknown;
  opening_hours?: unknown[];
  listings_count?: {
    sold?: number;
    rented?: number;
    for_rent?: number;
    for_sale?: number;
    new_build?: number;
  };
  intermediary_id?: unknown;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "M4CABaoTPq6s1B6LAoxZ5n",
});

const response = await fetch(`https://api.piloterr.com/v2/seloger/agency?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SelogerAgency;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/seloger/agency
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "M4CABaoTPq6s1B6LAoxZ5n"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "M4CABaoTPq6s1B6LAoxZ5n",
  "url": "https://www.seloger.com/professionnels-immobilier/M4CABaoTPq6s1B6LAoxZ5n",
  "logo": {
    "alt": null,
    "src": "https://mms.seloger.com/a/5/7/7/a577d0c9-752f-4537-9862-5182d530fe88.jpg?ci_eqs=&ci_seal=23afc049a18a224849909bf9ee190f1e2bd105b9&w=240"
  },
  "name": "ABSOLUTE HABITAT ARCACHON-BORDEAUX",
  "email": "example",
  "siren": "517668968",
  "siret": "51766896800020",
  "rating": {
    "value": 4.9,
    "reviews_count": 18
  },
  "address": {
    "city": "Bordeaux",
    "street": "44 Cours de Verdun",
    "country": "fr",
    "latitude": 44.847603,
    "zip_code": "33000",
    "longitude": -0.57628196
  },
  "network": null,
  "reviews": {
    "count": 18,
    "result": [
      {
        "id": "2083533789",
        "date": "2026-10-01T00:00:00.000Z",
        "text": "Heureuse nouvelle propriétaire d'un appartement à Bordeaux, je tiens à souligner la qualité de l'accompagnement assuré par Yann Derrien d…",
        "origin": "MEILLEURSAGENTS",
        "rating": 5,
        "language": "fr",
        "reviewer_name": "example"
      },
      {
        "id": "2083477352",
        "date": "2026-02-16T00:00:00.000Z",
        "text": "Yann fut empathique, disponible, aimable, bref humainement à niveau. Je n'étais pas fan des personnes pratiquant ce métier à ce jour. Auj…",
        "origin": "MEILLEURSAGENTS",
        "rating": 4,
        "language": "fr",
        "reviewer_name": "example"
      }
    ]
  },
  "website": "https://www.absolutehabitat.com/",
  "services": [],
  "languages": null,
  "legal_form": "Société à responsabilité limitée (sans autre indication)",
  "legal_name": "SARL ABSOLUTE HABITAT",
  "profile_id": "aviv.profileId.a268e18d-a83e-41b1-bda7-aa0a70e2e4ed",
  "properties": [
    {
      "id": "26681SW32D46",
      "latitude": 44.84368521645649,
      "longitude": -0.563319141626806
    },
    {
      "id": "268N38FVN58P",
      "latitude": 44.83944307029171,
      "longitude": -0.5765728853287054
    }
  ],
  "sold_count": 91,
  "phone_number": "example",
  "team_members": [
    {
      "name": "Mathias OGE",
      "role": "Négociateur vente",
      "picture": "https://thumbor.meilleursagents.com:443/0McpKDKWdSeJSp1q0fMKHMNkrAU=/contacts/a8/3a/a83abc1fbaac157d1ef2dd81f80da9d2e052d60b.jpg"
    },
    {
      "name": "Caroline Saurel",
      "role": "Négociatrice vente",
      "picture": "https://thumbor.meilleursagents.com:443/RppvSIaplZsc5TMGcQaHpz1YLnQ=/contacts/0b/47/0b47da9c0bdbf6114634009cbc7e80ca86e4caa7.jpg"
    }
  ],
  "mobile_number": null,
  "opening_hours": [],
  "listings_count": {
    "sold": 91,
    "rented": 0,
    "for_rent": 0,
    "for_sale": 55,
    "new_build": 0
  },
  "intermediary_id": null
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `logo` | object |  |
| `logo.alt` | null |  |
| `logo.src` | string |  |
| `name` | string |  |
| `email` | string |  |
| `siren` | string |  |
| `siret` | string |  |
| `rating` | object |  |
| `rating.value` | number |  |
| `rating.reviews_count` | integer |  |
| `address` | object |  |
| `address.city` | string |  |
| `address.street` | string |  |
| `address.country` | string |  |
| `address.latitude` | number |  |
| `address.zip_code` | string |  |
| `address.longitude` | number |  |
| `network` | null |  |
| `reviews` | object |  |
| `reviews.count` | integer |  |
| `reviews.result[]` | object[] |  |
| `website` | string |  |
| `services` | any[] |  |

## SeLoger Agency Rent API

Retrieve paginated rental listings published by a SeLoger agency from its agency ID, profile URL or legacy numeric ID.

`GET | POST https://api.piloterr.com/v2/seloger/agency/rent` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | The SeLoger agency to list, as one of: |
| `page` | number | — | Page number, 20 listings per page. A page past the last one returns an empty `results` array. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/seloger/agency/rent",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "7RznN5meLVFjnybjBiLYAD",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SelogerAgencyRent = {
  results?: {
    id?: string;
    cps?: string;
    url?: string;
    tags?: {
      is_new?: boolean;
      has3_d_visit?: boolean;
      is_exclusive?: boolean;
      has_brokerage_fee?: boolean;
    };
    type?: string;
    brand?: string;
    portal?: string;
    status?: string;
    ab_test?: Record<string, unknown>;
    display?: string;
    gallery?: {
      images?: Record<string, unknown>[];
    };
    location?: {
      address?: Record<string, unknown>;
      is_address_published?: boolean;
    };
    metadata?: {
      id?: string;
      status?: Record<string, unknown>;
      legacy_id?: string;
      update_date?: string;
      creation_date?: string;
    };
    provider?: {
      address?: string;
      imprint_url?: unknown;
      profile_url?: string;
      agency_strip?: Record<string, unknown>;
      contact_card?: Record<string, unknown>;
      display_links?: boolean;
      phone_numbers?: string[];
      publisher_type?: string;
      is_private_owner?: boolean;
      intermediary_card?: Record<string, unknown>;
      agency_legal_informations?: string[];
    };
    raw_data?: {
      price?: number;
      nbroom?: number;
      surface?: Record<string, unknown>;
      nbbedroom?: number;
      providercity?: string;
      property_type?: string;
      providerzipcode?: string;
      geo_id_hierarchy?: Record<string, unknown>[];
      distribution_type?: string;
      property_type_label?: string;
      offerer_marketing_key?: string;
      contact_location_enabled?: boolean;
    };
    tracking?: {
      id?: string;
      city?: string;
      name?: string;
      price?: number;
      region?: string;
      country?: string;
      currency?: string;
      province?: string;
      zip_code?: string;
      client_id?: string;
      legacy_id?: string;
      list_name?: string;
      estate_type?: string;
      product_type?: string;
      building_state?: string;
      distribution_type?: string;
      energy_certificate?: string;
    };
    hard_facts?: {
      facts?: Record<string, unknown>[];
      price?: Record<string, unknown>;
      title?: string;
      keyfacts?: string[];
      short_title?: string;
    };
    energy_class?: string;
    card_provider?: {
      title?: unknown;
      logo_url?: unknown;
      subtitle?: string;
      agency_strip?: Record<string, unknown>;
    };
    legacy_tracking?: {
      id?: string;
      media?: number;
      price?: number;
      space?: number;
      id_duo?: number;
      id_solo?: number;
      nb_rooms?: number;
      position?: number;
      client_id?: string;
      list_name?: string;
      photos_nb?: number;
      client_type?: string;
      estate_type?: number;
      nb_bedrooms?: number;
      parent_site?: string;
      product_type?: string;
      energy_letter?: string;
      product_variant?: string;
      distribution_type?: string;
      estate_postalcode?: string;
      product_geolocation?: string;
    };
    main_description?: {
      headline?: string;
      description?: string;
    };
    has_a_i_enrichment?: boolean;
  }[];
  agency_id?: string;
  pagination?: {
    next?: unknown;
    current?: number;
    per_page?: number;
    total_pages?: number;
    has_next_page?: boolean;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "7RznN5meLVFjnybjBiLYAD",
});

const response = await fetch(`https://api.piloterr.com/v2/seloger/agency/rent?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SelogerAgencyRent;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/seloger/agency/rent
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "7RznN5meLVFjnybjBiLYAD"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "26UA1MYZK44A",
      "cps": "26UA1MYZK44A",
      "url": "https://www.seloger.com/annonce/location/occitanie/haute-garonne-31/toulouse-31000/26UA1MYZK44A",
      "tags": {
        "is_new": true,
        "has3_d_visit": false,
        "is_exclusive": false,
        "has_brokerage_fee": false
      },
      "type": "PROFESSIONAL",
      "brand": "seloger",
      "portal": "seloger",
      "status": "Published",
      "ab_test": {},
      "display": "classified",
      "gallery": {
        "images": [
          {},
          {}
        ]
      },
      "location": {
        "address": {},
        "is_address_published": false
      },
      "metadata": {
        "id": "26UA1MYZK44A",
        "status": {},
        "legacy_id": "286230363",
        "update_date": "2026-11-17T02:36:13.569Z",
        "creation_date": "2026-11-15T16:30:00Z"
      },
      "provider": {
        "address": "43 avenue de Toulouse, 31320 Castanet Tolosan",
        "imprint_url": null,
        "profile_url": "example",
        "agency_strip": {},
        "contact_card": {},
        "display_links": true,
        "phone_numbers": [
          "+33100000000"
        ],
        "publisher_type": "AGENCY",
        "is_private_owner": false,
        "intermediary_card": {},
        "agency_legal_informations": [
          "BH IMMOBILIER",
          "<b>Siège:</b> 43 AVENUE DE TOULOUSE, 31320 CASTANET TOLOSAN"
        ]
      },
      "raw_data": {
        "price": 890,
        "nbroom": 2,
        "surface": {},
        "nbbedroom": 1,
        "providercity": "Castanet Tolosan",
        "property_type": "APARTMENT",
        "providerzipcode": "31320",
        "geo_id_hierarchy": [
          {},
          {}
        ],
        "distribution_type": "RENT",
        "property_type_label": "Appartement",
        "offerer_marketing_key": "2278",
        "contact_location_enabled": false
      },
      "tracking": {
        "id": "26UA1MYZK44A",
        "city": "Toulouse",
        "name": "classified",
        "price": 890,
        "region": "Occitanie",
        "country": "France",
        "currency": "EUR",
        "province": "Haute-Garonne",
        "zip_code": "31000",
        "client_id": "RC-079919",
        "legacy_id": "286230363",
        "list_name": "classified_detail_similars_bottom",
        "estate_type": "av_2",
        "product_type": "standard",
        "building_state": "FIRST_TIME_USE",
        "distribution_type": "1",
        "energy_certificate": "C"
      },
      "hard_facts": {
        "facts": [
          {},
          {}
        ],
        "price": {},
        "title": "Appartement à louer • Première occupation",
        "keyfacts": [
          "2 pièces",
          "1 chambre"
        ],
        "short_title": "Appartement"
      },
      "energy_class": "C",
      "card_provider": {
        "title": null,
        "logo_url": null,
        "subtitle": "Votre contact",
        "agency_strip": {}
      },
      "legacy_tracking": {
        "id": "286230363",
        "media": 0,
        "price": 890,
        "space": 41,
        "id_duo": 286230363,
        "id_solo": 286230363,
        "nb_rooms": 2,
        "position": 0,
        "client_id": "RC-079919",
        "list_name": "detail",
        "photos_nb": 6,
        "client_type": "pro",
        "estate_type": 1,
        "nb_bedrooms": 1,
        "parent_site": "SL",
        "product_type": "estate",
        "energy_letter": "C",
        "product_variant": "classified",
        "distribution_type": "1",
        "estate_postalcode": "31000",
        "product_geolocation": "localisation_city"
      },
      "main_description": {
        "headline": "Appartement Toulouse 2 pièce(s) 41 m2",
        "description": "TOULOUSE, en plein coeur du quartier JEAN JAURES, magnifique T2 de 41 m² entièrement rénové au 1er étage d'un petit immeuble de 6 lots: E…"
      },
      "has_a_i_enrichment": true
    },
    {
      "id": "26B649HGJRCI",
      "cps": "26B649HGJRCI",
      "url": "https://www.seloger.com/annonce/location/occitanie/haute-garonne-31/castanet-tolosan-31320/26B649HGJRCI",
      "tags": {
        "is_new": false,
        "has3_d_visit": false,
        "is_exclusive": false,
        "has_brokerage_fee": false
      },
      "type": "PROFESSIONAL",
      "brand": "seloger",
      "portal": "seloger",
      "status": "Published",
      "ab_test": {},
      "display": "classified",
      "gallery": {
        "images": [
          {},
          {}
        ]
      },
      "location": {
        "address": {},
        "is_address_published": false
      },
      "metadata": {
        "id": "26B649HGJRCI",
        "status": {},
        "legacy_id": "284665823",
        "update_date": "2026-11-05T01:36:17.842Z",
        "creation_date": "2026-11-03T13:30:00Z"
      },
      "provider": {
        "address": "43 avenue de Toulouse, 31320 Castanet Tolosan",
        "imprint_url": null,
        "profile_url": "example",
        "agency_strip": {},
        "contact_card": {},
        "display_links": true,
        "phone_numbers": [
          "+33100000000"
        ],
        "publisher_type": "AGENCY",
        "is_private_owner": false,
        "intermediary_card": {},
        "agency_legal_informations": [
          "BH IMMOBILIER",
          "<b>Siège:</b> 43 AVENUE DE TOULOUSE, 31320 CASTANET TOLOSAN"
        ]
      },
      "raw_data": {
        "price": 791.94,
        "nbroom": 3,
        "surface": {},
        "nbbedroom": 2,
        "providercity": "Castanet Tolosan",
        "property_type": "APARTMENT",
        "providerzipcode": "31320",
        "geo_id_hierarchy": [
          {},
          {}
        ],
        "distribution_type": "RENT",
        "property_type_label": "Appartement",
        "offerer_marketing_key": "NH009",
        "contact_location_enabled": false
      },
      "tracking": {
        "id": "26B649HGJRCI",
        "city": "Castanet-Tolosan",
        "name": "classified",
        "price": 791.94,
        "region": "Occitanie",
        "country": "France",
        "currency": "EUR",
        "province": "Haute-Garonne",
        "zip_code": "31320",
        "client_id": "RC-079919",
        "legacy_id": "284665823",
        "list_name": "classified_detail_similars_bottom",
        "estate_type": "av_2",
        "product_type": "standard",
        "distribution_type": "1",
        "energy_certificate": "B"
      },
      "hard_facts": {
        "facts": [
          {},
          {}
        ],
        "price": {},
        "title": "Appartement à louer",
        "keyfacts": [
          "3 pièces",
          "2 chambres"
        ],
        "short_title": "Appartement"
      },
      "energy_class": "B",
      "card_provider": {
        "title": null,
        "logo_url": null,
        "subtitle": "Votre contact",
        "agency_strip": {}
      },
      "legacy_tracking": {
        "id": "284665823",
        "media": 0,
        "price": 791.94,
        "space": 58,
        "id_duo": 284665823,
        "id_solo": 284665823,
        "nb_rooms": 3,
        "position": 0,
        "client_id": "RC-079919",
        "list_name": "detail",
        "photos_nb": 6,
        "client_type": "pro",
        "estate_type": 1,
        "nb_bedrooms": 2,
        "parent_site": "SL",
        "product_type": "estate",
        "energy_letter": "B",
        "product_variant": "classified",
        "distribution_type": "1",
        "estate_postalcode": "31320",
        "product_geolocation": "localisation_city",
        "year_of_construction": 2012
      },
      "main_description": {
        "headline": "Appartement Castanet Tolosan   3 pièce(s)   58 m2",
        "description": "CASTANET TOLOSAN - Venez visiter cet appartement T3 d'une superficie de 58 m² situé au premier étage d'une résidence avec ascenseur. Il s…"
      },
      "has_a_i_enrichment": true
    }
  ],
  "agency_id": "7RznN5meLVFjnybjBiLYAD",
  "pagination": {
    "next": null,
    "current": 1,
    "per_page": 20,
    "total_pages": 1,
    "has_next_page": false,
    "total_results": 12
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].cps` | string |  |
| `results[].url` | string |  |
| `results[].tags` | object |  |
| `results[].type` | string |  |
| `results[].brand` | string |  |
| `results[].portal` | string |  |
| `results[].status` | string |  |
| `results[].ab_test` | object |  |
| `results[].display` | string |  |
| `results[].gallery` | object |  |
| `results[].location` | object |  |
| `results[].metadata` | object |  |
| `results[].provider` | object |  |
| `results[].raw_data` | object |  |
| `results[].tracking` | object |  |
| `results[].hard_facts` | object |  |
| `results[].energy_class` | string |  |
| `results[].card_provider` | object |  |
| `results[].legacy_tracking` | object |  |
| `results[].main_description` | object |  |
| `results[].has_a_i_enrichment` | boolean |  |
| `agency_id` | string |  |
| `pagination` | object |  |

## SeLoger Agency Sale API

Retrieve paginated for-sale listings published by a SeLoger agency from its agency ID, profile URL or legacy numeric ID.

`GET | POST https://api.piloterr.com/v2/seloger/agency/sale` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | The SeLoger agency to list, as one of: |
| `page` | number | — | Page number, 20 listings per page. A page past the last one returns an empty `results` array. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/seloger/agency/sale",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "7RznN5meLVFjnybjBiLYAD",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SelogerAgencySale = {
  results?: {
    id?: string;
    cps?: string;
    url?: string;
    tags?: {
      is_new?: boolean;
      has3_d_visit?: boolean;
      is_exclusive?: boolean;
      has_brokerage_fee?: boolean;
    };
    type?: string;
    brand?: string;
    portal?: string;
    status?: string;
    ab_test?: Record<string, unknown>;
    display?: string;
    gallery?: {
      images?: Record<string, unknown>[];
    };
    location?: {
      address?: Record<string, unknown>;
      is_address_published?: boolean;
    };
    metadata?: {
      id?: string;
      status?: Record<string, unknown>;
      legacy_id?: string;
      update_date?: string;
      creation_date?: string;
    };
    provider?: {
      address?: string;
      imprint_url?: unknown;
      profile_url?: string;
      agency_strip?: Record<string, unknown>;
      contact_card?: Record<string, unknown>;
      display_links?: boolean;
      phone_numbers?: string[];
      publisher_type?: string;
      is_private_owner?: boolean;
      intermediary_card?: Record<string, unknown>;
      agency_legal_informations?: string[];
    };
    raw_data?: {
      price?: number;
      nbroom?: number;
      surface?: Record<string, unknown>;
      nbbedroom?: number;
      providercity?: string;
      property_type?: string;
      providerzipcode?: string;
      geo_id_hierarchy?: Record<string, unknown>[];
      distribution_type?: string;
      property_sub_type?: string;
      property_type_label?: string;
      offerer_marketing_key?: string;
      contact_location_enabled?: boolean;
    };
    tracking?: {
      id?: string;
      city?: string;
      name?: string;
      price?: number;
      region?: string;
      country?: string;
      currency?: string;
      province?: string;
      zip_code?: string;
      client_id?: string;
      legacy_id?: string;
      list_name?: string;
      estate_type?: string;
      product_type?: string;
      distribution_type?: string;
      energy_certificate?: string;
    };
    hard_facts?: {
      facts?: Record<string, unknown>[];
      price?: Record<string, unknown>;
      title?: string;
      keyfacts?: string[];
      short_title?: string;
    };
    energy_class?: string;
    card_provider?: {
      title?: unknown;
      logo_url?: unknown;
      subtitle?: string;
      agency_strip?: Record<string, unknown>;
    };
    legacy_tracking?: {
      id?: string;
      media?: number;
      price?: number;
      space?: number;
      id_duo?: number;
      id_solo?: number;
      nb_rooms?: number;
      position?: number;
      client_id?: string;
      list_name?: string;
      photos_nb?: number;
      client_type?: string;
      estate_type?: number;
      nb_bedrooms?: number;
      parent_site?: string;
      product_type?: string;
      energy_letter?: string;
      product_variant?: string;
      distribution_type?: string;
      estate_postalcode?: string;
      product_geolocation?: string;
      year_of_construction?: number;
    };
    main_description?: {
      headline?: string;
      description?: string;
    };
    has_a_i_enrichment?: boolean;
  }[];
  agency_id?: string;
  pagination?: {
    next?: number;
    current?: number;
    per_page?: number;
    total_pages?: number;
    has_next_page?: boolean;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "7RznN5meLVFjnybjBiLYAD",
});

const response = await fetch(`https://api.piloterr.com/v2/seloger/agency/sale?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SelogerAgencySale;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/seloger/agency/sale
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "7RznN5meLVFjnybjBiLYAD"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "263NS6YGF4GJ",
      "cps": "263NS6YGF4GJ",
      "url": "https://www.seloger.com/annonce/achat/occitanie/haute-garonne-31/vigoulet-auzil-31320/263NS6YGF4GJ",
      "tags": {
        "is_new": false,
        "has3_d_visit": false,
        "is_exclusive": false,
        "has_brokerage_fee": false
      },
      "type": "PROFESSIONAL",
      "brand": "seloger",
      "portal": "seloger",
      "status": "Published",
      "ab_test": {},
      "display": "classified",
      "gallery": {
        "images": [
          {},
          {}
        ]
      },
      "location": {
        "address": {},
        "is_address_published": false
      },
      "metadata": {
        "id": "263NS6YGF4GJ",
        "status": {},
        "legacy_id": "265376927",
        "update_date": "2026-11-02T12:16:12.292Z",
        "creation_date": "2026-04-03T15:01:00Z"
      },
      "provider": {
        "address": "43 avenue de Toulouse, 31320 Castanet Tolosan",
        "imprint_url": null,
        "profile_url": "example",
        "agency_strip": {},
        "contact_card": {},
        "display_links": true,
        "phone_numbers": [
          "+33100000000"
        ],
        "publisher_type": "AGENCY",
        "is_private_owner": false,
        "intermediary_card": {},
        "agency_legal_informations": [
          "BH IMMOBILIER",
          "<b>Siège:</b> 43 AVENUE DE TOULOUSE, 31320 CASTANET TOLOSAN"
        ]
      },
      "raw_data": {
        "price": 625000,
        "nbroom": 6,
        "surface": {},
        "nbbedroom": 5,
        "providercity": "Castanet Tolosan",
        "property_type": "HOUSE",
        "providerzipcode": "31320",
        "geo_id_hierarchy": [
          {},
          {}
        ],
        "distribution_type": "BUY",
        "property_sub_type": "BUNGALOW",
        "property_type_label": "Maison",
        "offerer_marketing_key": "JEB3731",
        "contact_location_enabled": false
      },
      "tracking": {
        "id": "263NS6YGF4GJ",
        "city": "Vigoulet-Auzil",
        "name": "classified",
        "price": 625000,
        "region": "Occitanie",
        "country": "France",
        "currency": "EUR",
        "province": "Haute-Garonne",
        "zip_code": "31320",
        "client_id": "RC-079919",
        "legacy_id": "265376927",
        "list_name": "classified_detail_similars_bottom",
        "estate_type": "av_5",
        "product_type": "standard",
        "distribution_type": "2",
        "energy_certificate": "C"
      },
      "hard_facts": {
        "facts": [
          {},
          {}
        ],
        "price": {},
        "title": "Maison de plain-pied à vendre",
        "keyfacts": [
          "6 pièces",
          "5 chambres"
        ],
        "short_title": "Maison de plain-pied"
      },
      "energy_class": "C",
      "card_provider": {
        "title": null,
        "logo_url": null,
        "subtitle": "Votre contact",
        "agency_strip": {}
      },
      "legacy_tracking": {
        "id": "265376927",
        "media": 0,
        "price": 625000,
        "space": 211.46,
        "id_duo": 265376927,
        "id_solo": 265376927,
        "nb_rooms": 6,
        "position": 0,
        "client_id": "RC-079919",
        "list_name": "detail",
        "photos_nb": 15,
        "client_type": "pro",
        "estate_type": 21,
        "nb_bedrooms": 5,
        "parent_site": "SL",
        "product_type": "estate",
        "energy_letter": "C",
        "product_variant": "classified",
        "distribution_type": "2",
        "estate_postalcode": "31320",
        "product_geolocation": "localisation_city",
        "year_of_construction": 1990
      },
      "main_description": {
        "headline": "Maison Vigoulet Auzil 6 pièce(s) 211.46 m2",
        "description": "Maison d'architecte à vendre. Vigoulet-Auzil Située dans un environnement calme et verdoyant, cette maison d'architecte unique saura vous…"
      },
      "has_a_i_enrichment": true
    },
    {
      "id": "26B216SDWNCU",
      "cps": "26B216SDWNCU",
      "url": "https://www.seloger.com/annonce/achat/occitanie/haute-garonne-31/toulouse-31000/26B216SDWNCU",
      "tags": {
        "is_new": false,
        "has3_d_visit": false,
        "is_exclusive": true,
        "has_brokerage_fee": false
      },
      "type": "PROFESSIONAL",
      "brand": "seloger",
      "portal": "seloger",
      "status": "Published",
      "ab_test": {},
      "display": "classified",
      "gallery": {
        "images": [
          {},
          {}
        ]
      },
      "location": {
        "address": {},
        "is_address_published": false
      },
      "metadata": {
        "id": "26B216SDWNCU",
        "status": {},
        "legacy_id": "264704127",
        "update_date": "2026-09-27T01:15:43.665Z",
        "creation_date": "2026-03-27T16:01:00Z"
      },
      "provider": {
        "address": "43 avenue de Toulouse, 31320 Castanet Tolosan",
        "imprint_url": null,
        "profile_url": "example",
        "agency_strip": {},
        "contact_card": {},
        "display_links": true,
        "phone_numbers": [
          "+33100000000"
        ],
        "publisher_type": "AGENCY",
        "is_private_owner": false,
        "intermediary_card": {},
        "agency_legal_informations": [
          "BH IMMOBILIER",
          "<b>Siège:</b> 43 AVENUE DE TOULOUSE, 31320 CASTANET TOLOSAN"
        ]
      },
      "raw_data": {
        "price": 209900,
        "nbroom": 3,
        "surface": {},
        "nbbedroom": 2,
        "providercity": "Castanet Tolosan",
        "property_type": "APARTMENT",
        "providerzipcode": "31320",
        "geo_id_hierarchy": [
          {},
          {}
        ],
        "distribution_type": "BUY",
        "property_type_label": "Appartement",
        "offerer_marketing_key": "RA9004",
        "contact_location_enabled": false
      },
      "tracking": {
        "id": "26B216SDWNCU",
        "city": "Toulouse",
        "name": "classified",
        "price": 209900,
        "region": "Occitanie",
        "country": "France",
        "currency": "EUR",
        "province": "Haute-Garonne",
        "zip_code": "31400",
        "client_id": "RC-079919",
        "legacy_id": "264704127",
        "list_name": "classified_detail_similars_bottom",
        "estate_type": "av_2",
        "product_type": "standard",
        "distribution_type": "2",
        "energy_certificate": "A"
      },
      "hard_facts": {
        "facts": [
          {},
          {}
        ],
        "price": {},
        "title": "Appartement à vendre",
        "keyfacts": [
          "3 pièces",
          "2 chambres"
        ],
        "short_title": "Appartement"
      },
      "energy_class": "A",
      "card_provider": {
        "title": null,
        "logo_url": null,
        "subtitle": "Votre contact",
        "agency_strip": {}
      },
      "legacy_tracking": {
        "id": "264704127",
        "media": 0,
        "price": 209900,
        "space": 59,
        "id_duo": 264704127,
        "id_solo": 264704127,
        "nb_rooms": 3,
        "position": 0,
        "client_id": "RC-079919",
        "list_name": "detail",
        "photos_nb": 12,
        "client_type": "pro",
        "estate_type": 1,
        "nb_bedrooms": 2,
        "parent_site": "SL",
        "product_type": "estate",
        "energy_letter": "A",
        "product_variant": "classified",
        "distribution_type": "2",
        "estate_postalcode": "31400",
        "product_geolocation": "localisation_city",
        "year_of_construction": 2021
      },
      "main_description": {
        "headline": "Appartement Toulouse Proche Labège 3 pièce(s) 59 m² au calme",
        "description": "Coup de coeur assuré pour ce 3 pièces situé en rez-de-jardin d'une résidence récente de 2021 € Ce T3 entièrement rénové d'environ 60m² sa…"
      },
      "has_a_i_enrichment": true
    }
  ],
  "agency_id": "7RznN5meLVFjnybjBiLYAD",
  "pagination": {
    "next": 2,
    "current": 1,
    "per_page": 20,
    "total_pages": 2,
    "has_next_page": true,
    "total_results": 25
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].cps` | string |  |
| `results[].url` | string |  |
| `results[].tags` | object |  |
| `results[].type` | string |  |
| `results[].brand` | string |  |
| `results[].portal` | string |  |
| `results[].status` | string |  |
| `results[].ab_test` | object |  |
| `results[].display` | string |  |
| `results[].gallery` | object |  |
| `results[].location` | object |  |
| `results[].metadata` | object |  |
| `results[].provider` | object |  |
| `results[].raw_data` | object |  |
| `results[].tracking` | object |  |
| `results[].hard_facts` | object |  |
| `results[].energy_class` | string |  |
| `results[].card_provider` | object |  |
| `results[].legacy_tracking` | object |  |
| `results[].main_description` | object |  |
| `results[].has_a_i_enrichment` | boolean |  |
| `agency_id` | string |  |
| `pagination` | object |  |

## SeLoger Property API

Efficiently extract detailed data from a SeLoger real estate listing including agency info, pricing, photos, description, and property criteria.

`GET | POST https://api.piloterr.com/v2/seloger/property` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A SeLoger property listing URL, for example the `url` field of a search result whose `portal` is `seloger`. |
| `return_page_source` | boolean | — | Whether to return the raw HTML source of the property page instead of parsed JSON data. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/seloger/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.seloger.com/annonce/achat/nouvelle-aquitaine/gironde-33/bordeaux-33000/26681SW32D46",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SelogerProperty = {
  id?: string;
  seo?: {
    head_info?: {
      title?: string;
      robots?: string;
      socials?: Record<string, unknown>[];
      canonical?: string;
      breadcrumb?: Record<string, unknown>[];
      description?: string;
      open_graphs?: Record<string, unknown>[];
      redirect_url?: string;
      structured_data?: Record<string, unknown>[][];
      title_with_count?: string;
    };
    breadcrumb?: {
      name?: string;
      slug?: string;
      type?: string;
      links?: Record<string, unknown>[];
      title?: string;
    };
  };
  tags?: {
    is_new?: boolean;
    has3_d_visit?: boolean;
    is_exclusive?: boolean;
    has_brokerage_fee?: boolean;
  };
  brand?: string;
  domains?: {
    medias?: {
      images?: Record<string, unknown>[];
      videos?: unknown[];
      floorplans?: unknown[];
      virtual_tours?: unknown[];
    };
  };
  farbwelt?: {
    logo?: {
      alt?: string;
      src?: string;
      extension?: string;
    };
    color?: string;
    teasers?: {
      type?: string;
      image?: Record<string, unknown>;
      link_target?: Record<string, unknown>;
    }[];
    text_color?: string;
    provider_name?: string;
  };
  metadata?: {
    status?: {
      status?: boolean;
      enrichments?: Record<string, unknown>;
    };
    legacy_id?: string;
    update_date?: string;
    creation_date?: string;
    is_new_build_project?: boolean;
  };
  raw_data?: {
    property_type?: string;
    geo_id_hierarchy?: {
      id?: string;
      type_key?: string;
    }[];
    distribution_type?: string;
    property_type_label?: string;
    distribution_sub_type?: {
      buy?: string;
    };
  };
  sections?: {
    key?: {
      keys?: Record<string, unknown>[];
    };
    price?: {
      base?: Record<string, unknown>;
      layout?: string;
      breakdown?: Record<string, unknown>;
      components?: Record<string, unknown>[];
    };
    energy?: {
      features?: Record<string, unknown>[];
      has_scales?: boolean;
      certificates?: Record<string, unknown>[];
    };
    gallery?: {
      images?: Record<string, unknown>[];
    };
    features?: {
      details?: Record<string, unknown>;
      preview?: Record<string, unknown>[];
    };
    location?: {
      address?: Record<string, unknown>;
      schools?: Record<string, unknown>;
      geometry?: Record<string, unknown>;
      is_address_published?: boolean;
    };
    mortgage?: {
      id?: string;
      zip?: string;
      city?: string;
      prov?: number;
      brand?: string;
      price?: number;
      region?: string;
      country?: string;
      sub_type?: string;
      monthly_amount?: number;
      show_rent_label?: boolean;
      federal_state_geo_id?: string;
      show_monthly_rate_label?: boolean;
      formatted_monthly_amount?: string;
    };
    documents?: {
      files?: unknown[];
      display?: boolean;
    };
    hard_facts?: {
      facts?: Record<string, unknown>[];
      price?: Record<string, unknown>;
      title?: string;
      keyfacts?: string[];
      short_title?: string;
    };
    partner_ad?: {
      show_partner_ad?: boolean;
    };
    description?: {
      texts?: Record<string, unknown>[];
      headline?: string;
      description?: string;
    };
    co_ownership?: {
      items?: Record<string, unknown>[];
    };
    enriched_media?: {
      medias?: unknown[];
    };
    area_description?: {
      headline?: string;
    };
    main_description?: {
      headline?: string;
      metadata?: Record<string, unknown>;
      description?: string;
    };
    price_comparison?: {
      data?: Record<string, unknown>;
      is_sale?: boolean;
      legal_text?: string;
      price_per_sqm?: string;
      has_main_price?: boolean;
      marker_position?: number;
      market_insights?: Record<string, unknown>;
    };
    seller_lead_link?: {
      funnel?: string;
      landing?: string;
    };
    extended_info_description?: {
      headline?: string;
    };
  };
  tracking?: {
    av_city?: string;
    av_items?: {
      id?: string;
      city?: string;
      name?: string;
      index?: number;
      price?: number;
      region?: string;
      country?: string;
      zip_code?: string;
      client_id?: string;
      legacy_id?: string;
      list_name?: string;
      estate_type?: string;
      product_type?: string;
      building_state?: string;
      distribution_type?: string;
      energy_certificate?: string;
    }[];
    av_category?: string;
    av_language?: string;
    av_zip_code?: string;
    av_initiative?: string;
    av_client_type?: string;
    av_environment?: string;
    av_energy_certificate?: string;
    av_estate_type_global?: string;
    av_distribution_type_global?: string;
  };
  advertising?: {
    slots_config?: {
      id?: string;
      size?: number[];
      device?: string;
      ad_unit?: string;
      specific_targeting?: Record<string, unknown>;
    }[];
    tracking_config?: {
      cp?: string;
      idtt?: string;
      pays?: string;
      prix?: number;
      d_p_e?: string;
      etage?: number;
      idtiers?: string;
      surface?: number;
      nb_pieces?: number;
      commodites?: string[];
      idtypebien?: string;
      naturebien?: string;
      si_parking?: number;
      nb_chambres?: number;
      prix_tranche?: string;
      mensualitefinance?: number;
    };
  };
  ai_enrichments?: {
    icon?: string;
    value?: string;
    raw_value?: string;
  }[];
  correlation_id?: string;
  legacy_tracking?: {
    site?: string;
    language?: string;
    pagename?: string;
    products?: {
      id?: string;
      media?: number;
      price?: number;
      space?: number;
      id_duo?: number;
      id_solo?: number;
      nb_rooms?: number;
      position?: number;
      client_id?: string;
      list_name?: string;
      photos_nb?: number;
      client_type?: string;
      estate_type?: number;
      nb_bedrooms?: number;
      parent_site?: string;
      product_type?: string;
      energy_letter?: string;
      product_variant?: string;
      distribution_type?: string;
      estate_postalcode?: string;
      product_geolocation?: string;
      year_of_construction?: number;
    }[];
    environment?: string;
    temp_variable_1?: string;
  };
  contact_sections?: {
    id?: string;
    brand?: string;
    static?: {
      phone_numbers?: string[];
    };
    sticky?: {
      phone_numbers?: string[];
    };
    provider?: {
      rating?: Record<string, unknown>;
      address?: string;
      website?: string;
      imprint_url?: unknown;
      profile_url?: string;
      contact_card?: Record<string, unknown>;
      display_links?: boolean;
      phone_numbers?: string[];
      publisher_type?: string;
      is_private_owner?: boolean;
      intermediary_card?: Record<string, unknown>;
      agency_legal_informations?: string[];
    };
    agency_id?: string;
    legacy_id?: string;
    contact_card?: {
      title?: string;
      rating?: number;
      subtitle?: string;
      agency_logo?: Record<string, unknown>;
      contact_logo?: Record<string, unknown>;
      phone_numbers?: string[];
      is_private_owner?: boolean;
    };
    contact_form?: {
      contact_card?: Record<string, unknown>;
      subject_label?: string;
      display_owner_flag?: boolean;
      should_send_lead_value?: boolean;
    };
    mobile_phones?: {
      title?: string;
      logo_url?: string;
      subtitle?: string;
      phone_numbers?: string[];
      is_private_owner?: boolean;
    };
    confirmation_page?: {
      is_finance_offer_button_enabled?: boolean;
    };
  };
  default_back_to_search?: string;
};

const params = new URLSearchParams({
  "query": "https://www.seloger.com/annonce/achat/nouvelle-aquitaine/gironde-33/bordeaux-33000/26681SW32D46",
});

const response = await fetch(`https://api.piloterr.com/v2/seloger/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SelogerProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/seloger/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.seloger.com/annonce/achat/nouvelle-aquitaine/gironde-33/bordeaux-33000/26681SW32D46"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "26681SW32D46",
  "seo": {
    "head_info": {
      "title": "Appartement à vendre T4/F4 80.42 m² 369250 € La Bastide Bordeaux (33100)",
      "robots": "index, follow, max-snippet:-1",
      "socials": [
        {},
        {}
      ],
      "canonical": "",
      "breadcrumb": [
        {},
        {}
      ],
      "description": "EXCLUSIVITÉ - BORDEAUX BASTIDE - L'AUTRE QUAI - APPARTEMENT T4 DE 80,42 M² AVEC LOGGIA, BALCON ET PARKING  Un emplacement recherché, de b…",
      "open_graphs": [
        {},
        {}
      ],
      "redirect_url": "",
      "structured_data": [
        [
          {},
          {}
        ],
        [
          {},
          {}
        ]
      ],
      "title_with_count": ""
    },
    "breadcrumb": {
      "name": "breadcrumb",
      "slug": "cdp-breadcrumb",
      "type": "cdp-breadcrumb",
      "links": [
        {},
        {}
      ],
      "title": "cdp-breadcrumb"
    }
  },
  "tags": {
    "is_new": true,
    "has3_d_visit": false,
    "is_exclusive": true,
    "has_brokerage_fee": false
  },
  "brand": "seloger",
  "domains": {
    "medias": {
      "images": [
        {},
        {}
      ],
      "videos": [],
      "floorplans": [],
      "virtual_tours": []
    }
  },
  "farbwelt": {
    "logo": {
      "alt": "logo-RC-080492",
      "src": "https://mms.seloger.com/a/5/7/7/a577d0c9-752f-4537-9862-5182d530fe88.jpg?ci_seal=23afc049a18a224849909bf9ee190f1e2bd105b9",
      "extension": ""
    },
    "color": "#d0d0d0",
    "teasers": [
      {
        "type": "MediumRectangleTop",
        "image": {},
        "link_target": {}
      },
      {
        "type": "MediumRectangleBottom",
        "image": {},
        "link_target": {}
      }
    ],
    "text_color": "dark",
    "provider_name": "ABSOLUTE HABITAT ARCACHON-BORDEAUX"
  },
  "metadata": {
    "status": {
      "status": true,
      "enrichments": {
        "geo": false,
        "media": false,
        "online_id": false,
        "intermediary": false,
        "contact_settings": false
      }
    },
    "legacy_id": "286606359",
    "update_date": "2026-11-20T02:06:21.298Z",
    "creation_date": "2026-11-18T05:22:00Z",
    "is_new_build_project": false
  },
  "raw_data": {
    "property_type": "APARTMENT",
    "geo_id_hierarchy": [
      {
        "id": "AD08FR13100",
        "type_key": "AD08"
      },
      {
        "id": "AD06FR34",
        "type_key": "AD06"
      }
    ],
    "distribution_type": "BUY",
    "property_type_label": "Appartement",
    "distribution_sub_type": {
      "buy": "RESALE"
    }
  },
  "sections": {
    "key": {
      "keys": [
        {},
        {}
      ]
    },
    "price": {
      "base": {
        "main": {},
        "type": "SALE"
      },
      "layout": "FRENCH_SALE",
      "breakdown": {
        "bar": [
          {},
          {}
        ],
        "groups": [
          {},
          {}
        ],
        "message": {},
        "total_project_costs": {}
      },
      "components": [
        {},
        {}
      ]
    },
    "energy": {
      "features": [
        {},
        {}
      ],
      "has_scales": true,
      "certificates": [
        {}
      ]
    },
    "gallery": {
      "images": [
        {},
        {}
      ]
    },
    "features": {
      "details": {
        "categories": [
          {},
          {}
        ]
      },
      "preview": [
        {},
        {}
      ]
    },
    "location": {
      "address": {
        "city": "Bordeaux",
        "country": "FRA",
        "district": "La Bastide",
        "zip_code": "33100"
      },
      "schools": {
        "public_schools": [
          {},
          {}
        ],
        "private_schools": [
          {},
          {}
        ]
      },
      "geometry": {
        "type": "Point",
        "coordinates": [
          -0.563319141626806,
          44.84368521645649
        ]
      },
      "is_address_published": true
    },
    "mortgage": {
      "id": "286606359",
      "zip": "33100",
      "city": "Bordeaux",
      "prov": 5.5,
      "brand": "seloger",
      "price": 369250,
      "region": "Nouvelle-Aquitaine",
      "country": "FRA",
      "sub_type": "RESALE",
      "monthly_amount": 2038,
      "show_rent_label": false,
      "federal_state_geo_id": "AD04FR27",
      "show_monthly_rate_label": true,
      "formatted_monthly_amount": "2 038"
    },
    "documents": {
      "files": [],
      "display": false
    },
    "hard_facts": {
      "facts": [
        {},
        {}
      ],
      "price": {
        "value": "369 250 €",
        "addition": {},
        "formatted": "369 250 €",
        "aria_label": "369250 €",
        "financial_link": {},
        "additional_information": "4 592 €/m²"
      },
      "title": "Appartement à vendre",
      "keyfacts": [
        "4 pièces",
        "3 chambres"
      ],
      "short_title": "Appartement"
    },
    "partner_ad": {
      "show_partner_ad": false
    },
    "description": {
      "texts": [
        {}
      ],
      "headline": "BORDEAUX BASTIDE - L'AUTRE QUAI - APPARTEMENT T4 DE 80,42 M² AV",
      "description": "EXCLUSIVITÉ - BORDEAUX BASTIDE - L'AUTRE QUAI - APPARTEMENT T4 DE 80,42 M² AVEC LOGGIA, BALCON ET PARKING\n\nUn emplacement recherché, de b…"
    },
    "co_ownership": {
      "items": [
        {},
        {}
      ]
    },
    "enriched_media": {
      "medias": []
    },
    "area_description": {
      "headline": "Emplacement"
    },
    "main_description": {
      "headline": "BORDEAUX BASTIDE - L'AUTRE QUAI - APPARTEMENT T4 DE 80,42 M² AV",
      "metadata": {
        "language": "fr"
      },
      "description": "EXCLUSIVITÉ - BORDEAUX BASTIDE - L'AUTRE QUAI - APPARTEMENT T4 DE 80,42 M² AVEC LOGGIA, BALCON ET PARKING\n\nUn emplacement recherché, de b…"
    },
    "price_comparison": {
      "data": {
        "low": "2 893",
        "high": "6 114",
        "value": 4469,
        "accuracy": 3
      },
      "is_sale": true,
      "legal_text": "Le prix au m² est automatiquement calculé par SeLoger en fonction du prix de vente et du nombre de m² du bien. La comparaison est réalisé…",
      "price_per_sqm": "4 591,52",
      "has_main_price": true,
      "marker_position": 53,
      "market_insights": {
        "city": "Bordeaux",
        "label": "Voir les tendances immo",
        "place_id": "NBH2FR9336",
        "transaction_type": "sell"
      }
    },
    "seller_lead_link": {
      "funnel": "https://www.seloger.com/estimation-immobiliere/simulateur-prix",
      "landing": "https://www.seloger.com/estimation-immobiliere.html"
    },
    "extended_info_description": {
      "headline": "Informations supplémentaires"
    }
  },
  "tracking": {
    "av_city": "Bordeaux",
    "av_items": [
      {
        "id": "26681SW32D46",
        "city": "Bordeaux",
        "name": "classified",
        "index": 0,
        "price": 369250,
        "region": "Nouvelle-Aquitaine",
        "country": "France",
        "zip_code": "33100",
        "client_id": "RC-080492",
        "legacy_id": "286606359",
        "list_name": "classified_detail",
        "estate_type": "av_2",
        "product_type": "standard",
        "building_state": "NEED_OF_RENOVATION",
        "distribution_type": "2",
        "energy_certificate": "C"
      }
    ],
    "av_category": "classified",
    "av_language": "fr",
    "av_zip_code": "33100",
    "av_initiative": "wl_cdp",
    "av_client_type": "pro",
    "av_environment": "live",
    "av_energy_certificate": "C",
    "av_estate_type_global": "av_2",
    "av_distribution_type_global": "2"
  },
  "advertising": {
    "slots_config": [
      {
        "id": "div-gam-ad-desktop-top-banner",
        "size": [
          728,
          90
        ],
        "device": "desktop",
        "ad_unit": "/199043128/360-seloger/achat/general/page-de-detail/leaderboard",
        "specific_targeting": {}
      },
      {
        "id": "ad-medium-rectangle-1",
        "size": [
          [
            300,
            250
          ],
          "fluid"
        ],
        "device": "desktop",
        "ad_unit": "/199043128/360-seloger/achat/general/page-de-detail/pave-haut",
        "specific_targeting": {}
      }
    ],
    "tracking_config": {
      "cp": "33100",
      "idtt": "2",
      "pays": "250",
      "prix": 370000,
      "d_p_e": "C",
      "etage": 4,
      "idtiers": "286606359",
      "surface": 80.42,
      "nb_pieces": 4,
      "commodites": [
        "ascenseur",
        "balcon"
      ],
      "idtypebien": "1",
      "naturebien": "1",
      "si_parking": 1,
      "nb_chambres": 3,
      "prix_tranche": "300000-500000",
      "mensualitefinance": 1669
    }
  },
  "ai_enrichments": [
    {
      "icon": "kitchen",
      "value": "Cuisine ouverte",
      "raw_value": "hasOpenKitchen"
    }
  ],
  "correlation_id": "53a54ca2-3ad1-4d55-be7e-f21e3fe6d825",
  "legacy_tracking": {
    "site": "SL",
    "language": "fr",
    "pagename": "detail",
    "products": [
      {
        "id": "286606359",
        "media": 0,
        "price": 369250,
        "space": 80.42,
        "id_duo": 286606359,
        "id_solo": 286606359,
        "nb_rooms": 4,
        "position": 0,
        "client_id": "62698",
        "list_name": "detail",
        "photos_nb": 18,
        "client_type": "pro",
        "estate_type": 1,
        "nb_bedrooms": 3,
        "parent_site": "SL",
        "product_type": "estate",
        "energy_letter": "C",
        "product_variant": "classified",
        "distribution_type": "2",
        "estate_postalcode": "33100",
        "product_geolocation": "localisation_street",
        "year_of_construction": 2006
      }
    ],
    "environment": "prod",
    "temp_variable_1": "WL"
  },
  "contact_sections": {
    "id": "26681SW32D46",
    "brand": "seloger",
    "static": {
      "phone_numbers": [
        "+33100000000"
      ]
    },
    "sticky": {
      "phone_numbers": [
        "+33100000000"
      ]
    },
    "provider": {
      "rating": {
        "link": "https://www.seloger.com/professionnels-immobilier/M4CABaoTPq6s1B6LAoxZ5n#?avisImmo=true",
        "rating": 4.9,
        "reviews": 18
      },
      "address": "44 Cours de Verdun, 33000 Bordeaux",
      "website": "https://www.absolutehabitat.com/",
      "imprint_url": null,
      "profile_url": "example",
      "contact_card": {
        "title": null,
        "display": false,
        "logo_url": null,
        "subtitle": "Votre contact"
      },
      "display_links": true,
      "phone_numbers": [
        "+33100000000"
      ],
      "publisher_type": "AGENCY",
      "is_private_owner": false,
      "intermediary_card": {
        "title": "ABSOLUTE HABITAT ARCACHON-BORDEAUX",
        "display": true,
        "logo_url": "https://mms.seloger.com/a/5/7/7/a577d0c9-752f-4537-9862-5182d530fe88.jpg?ci_seal=23afc049a18a224849909bf9ee190f1e2bd105b9",
        "subtitle": "Proposé par une agence immobilière",
        "logo_href": "https://www.seloger.com/professionnels-immobilier/M4CABaoTPq6s1B6LAoxZ5n"
      },
      "agency_legal_informations": [
        "Société à responsabilité limitée (sans autre indication) SARL ABSOLUTE HABITAT",
        "<b>Siège:</b> 44 COURS DE VERDUN, 33000 BORDEAUX"
      ]
    },
    "agency_id": "RC-080492",
    "legacy_id": "286606359",
    "contact_card": {
      "title": "ABSOLUTE HABITAT ARCACHON-BORDEAUX",
      "rating": 4.9,
      "subtitle": "Proposé par une agence immobilière",
      "agency_logo": {
        "display": true,
        "logo_url": "https://mms.seloger.com/a/5/7/7/a577d0c9-752f-4537-9862-5182d530fe88.jpg?ci_seal=23afc049a18a224849909bf9ee190f1e2bd105b9"
      },
      "contact_logo": {
        "display": false,
        "logo_url": null
      },
      "phone_numbers": [
        "+33100000000"
      ],
      "is_private_owner": false
    },
    "contact_form": {
      "contact_card": {
        "title": "ABSOLUTE HABITAT ARCACHON-BORDEAUX",
        "logo_url": "https://mms.seloger.com/a/5/7/7/a577d0c9-752f-4537-9862-5182d530fe88.jpg?ci_seal=23afc049a18a224849909bf9ee190f1e2bd105b9",
        "subtitle": "Proposé par une agence immobilière",
        "phone_numbers": [
          "+33100000000"
        ],
        "is_private_owner": false
      },
      "subject_label": "Mon message",
      "display_owner_flag": true,
      "should_send_lead_value": true
    },
    "mobile_phones": {
      "title": "ABSOLUTE HABITAT ARCACHON-BORDEAUX",
      "logo_url": "https://mms.seloger.com/a/5/7/7/a577d0c9-752f-4537-9862-5182d530fe88.jpg?ci_seal=23afc049a18a224849909bf9ee190f1e2bd105b9",
      "subtitle": "Proposé par une agence immobilière",
      "phone_numbers": [
        "+33100000000"
      ],
      "is_private_owner": false
    },
    "confirmation_page": {
      "is_finance_offer_button_enabled": false
    }
  },
  "default_back_to_search": "distributionTypes=Buy&estateTypes=Apartment&locations=AD08FR13100&priceMax=443100&priceMin=295400"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `seo` | object |  |
| `seo.head_info` | object |  |
| `seo.breadcrumb` | object |  |
| `tags` | object |  |
| `tags.is_new` | boolean |  |
| `tags.has3_d_visit` | boolean |  |
| `tags.is_exclusive` | boolean |  |
| `tags.has_brokerage_fee` | boolean |  |
| `brand` | string |  |
| `domains` | object |  |
| `domains.medias` | object |  |
| `farbwelt` | object |  |
| `farbwelt.logo` | object |  |
| `farbwelt.color` | string |  |
| `farbwelt.teasers[]` | object[] |  |
| `farbwelt.text_color` | string |  |
| `farbwelt.provider_name` | string |  |
| `metadata` | object |  |
| `metadata.status` | object |  |
| `metadata.legacy_id` | string |  |
| `metadata.update_date` | string |  |
| `metadata.creation_date` | string |  |
| `metadata.is_new_build_project` | boolean |  |
| `raw_data` | object |  |

## SeLoger Search API

Efficiently extract real estate listings from SeLoger search pages for market insights, property management, and investment analysis.

`GET | POST https://api.piloterr.com/v2/seloger/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A SeLoger search results URL. Run a search on seloger.com and copy the URL of the results page: location, property type, price, surface and rooms filters are all applied. |
| `return_page_source` | boolean | — | Whether to return the raw HTML source of the search results page instead of parsed JSON data. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/seloger/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.seloger.com/classified-search?distributionTypes=Buy&estateTypes=House,Apartment&locations=AD08FR13100",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SelogerSearch = {
  id?: string;
  cps?: string;
  url?: string;
  tags?: {
    is_new?: boolean;
    has3_d_visit?: boolean;
    is_exclusive?: boolean;
    has_brokerage_fee?: boolean;
  };
  type?: string;
  brand?: string;
  portal?: string;
  status?: string;
  ab_test?: Record<string, unknown>;
  display?: string;
  gallery?: {
    images?: {
      alt?: string;
      key?: string;
      url?: string;
      classification?: Record<string, unknown>;
    }[];
    floorplans?: {
      alt?: string;
      key?: string;
      url?: string;
      classification?: Record<string, unknown>;
    }[];
    available_features?: {
      floorplans?: boolean;
      virtual_tours?: boolean;
    };
  };
  location?: {
    address?: {
      city?: string;
      country?: string;
      district?: string;
      zip_code?: string;
    };
    is_address_published?: boolean;
  };
  metadata?: {
    id?: string;
    status?: {
      status?: string;
      enrichments?: Record<string, unknown>;
    };
    legacy_id?: string;
    update_date?: string;
    creation_date?: string;
  };
  provider?: {
    address?: string;
    website?: string;
    imprint_url?: unknown;
    profile_url?: string;
    agency_strip?: {
      font_color?: string;
      agency_color?: string;
    };
    contact_card?: {
      title?: string;
      display?: boolean;
      logo_url?: unknown;
      subtitle?: string;
    };
    display_links?: boolean;
    phone_numbers?: string[];
    publisher_type?: string;
    is_private_owner?: boolean;
    intermediary_card?: {
      title?: string;
      display?: boolean;
      logo_url?: string;
      subtitle?: string;
      logo_href?: string;
    };
    agency_legal_informations?: string[];
  };
  raw_data?: {
    price?: number;
    nbroom?: number;
    surface?: {
      main?: number;
      plot?: unknown;
    };
    nbbedroom?: number;
    providercity?: string;
    property_type?: string;
    providerzipcode?: string;
    geo_id_hierarchy?: {
      id?: string;
      type_key?: string;
    }[];
    distribution_type?: string;
    property_type_label?: string;
    offerer_marketing_key?: string;
    contact_location_enabled?: boolean;
  };
  tracking?: {
    id?: string;
    city?: string;
    name?: string;
    price?: number;
    region?: string;
    country?: string;
    currency?: string;
    province?: string;
    zip_code?: string;
    client_id?: string;
    legacy_id?: string;
    list_name?: string;
    estate_type?: string;
    product_type?: string;
    distribution_type?: string;
    energy_certificate?: string;
  };
  hard_facts?: {
    facts?: {
      type?: string;
      label?: string;
      value?: string;
      split_value?: string;
    }[];
    price?: {
      value?: string;
      formatted?: string;
      modifiers?: string;
      aria_label?: string;
      unit_postfix?: Record<string, unknown>;
      charges_label?: string;
      financial_link?: Record<string, unknown>;
      additional_information?: string;
    };
    title?: string;
    keyfacts?: string[];
    short_title?: string;
  };
  energy_class?: string;
  card_provider?: {
    title?: string;
    logo_url?: unknown;
    subtitle?: string;
    agency_strip?: {
      font_color?: string;
      agency_color?: string;
    };
  };
  legacy_tracking?: {
    id?: string;
    media?: number;
    price?: number;
    space?: number;
    id_duo?: number;
    id_solo?: number;
    nb_rooms?: number;
    position?: number;
    client_id?: string;
    list_name?: string;
    photos_nb?: number;
    client_type?: string;
    estate_type?: number;
    nb_bedrooms?: number;
    parent_site?: string;
    product_type?: string;
    energy_letter?: string;
    product_variant?: string;
    distribution_type?: string;
    estate_postalcode?: string;
    product_geolocation?: string;
    year_of_construction?: number;
  };
  main_description?: {
    headline?: string;
    description?: string;
  };
  has_a_i_enrichment?: boolean;
}[];

const params = new URLSearchParams({
  "query": "https://www.seloger.com/classified-search?distributionTypes=Buy&estateTypes=House,Apartment&locations=AD08FR13100",
});

const response = await fetch(`https://api.piloterr.com/v2/seloger/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SelogerSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/seloger/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.seloger.com/classified-search?distributionTypes=Buy&estateTypes=House,Apartment&locations=AD08FR13100"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
[
  {
    "id": "26V1WATWTBCN",
    "cps": "26V1WATWTBCN",
    "url": "https://www.seloger.com/annonce/location/nouvelle-aquitaine/gironde-33/bordeaux-33000/26V1WATWTBCN",
    "tags": {
      "is_new": false,
      "has3_d_visit": true,
      "is_exclusive": false,
      "has_brokerage_fee": false
    },
    "type": "PROFESSIONAL",
    "brand": "seloger",
    "portal": "seloger",
    "status": "Published",
    "ab_test": {},
    "display": "classified",
    "gallery": {
      "images": [
        {},
        {}
      ],
      "floorplans": [
        {},
        {}
      ],
      "available_features": {
        "floorplans": true,
        "virtual_tours": true
      }
    },
    "location": {
      "address": {
        "city": "Bordeaux",
        "country": "France",
        "district": "La Bastide",
        "zip_code": "33000"
      },
      "is_address_published": true
    },
    "metadata": {
      "id": "26V1WATWTBCN",
      "status": {
        "status": "Ready",
        "enrichments": {}
      },
      "legacy_id": "284667809",
      "update_date": "2026-11-06T17:26:07.951Z",
      "creation_date": "2026-11-03T13:46:00Z"
    },
    "provider": {
      "address": "145, route de la gare, 44120 VERTOU",
      "website": "https://www.lazare-immo.com/",
      "imprint_url": null,
      "profile_url": "example",
      "agency_strip": {
        "font_color": "#FFFFFF",
        "agency_color": "#903030"
      },
      "contact_card": {
        "title": "Lazare Invest Immo",
        "display": true,
        "logo_url": null,
        "subtitle": "Votre contact"
      },
      "display_links": true,
      "phone_numbers": [
        "+33100000000"
      ],
      "publisher_type": "AGENCY",
      "is_private_owner": false,
      "intermediary_card": {
        "title": "Lazare invest immo",
        "display": true,
        "logo_url": "https://cdnihddipa.cloudimg.io/0/4/1/4/04149b84-b0d0-48cd-a459-4566ce4e2644.jpg?ci_seal=8e848ba82a8042840cd4948a50ec1e67d8803442",
        "subtitle": "Proposé par une agence immobilière",
        "logo_href": "https://www.seloger.com/professionnels-immobilier/X9mw239a4ARnsCMWXUBAad"
      },
      "agency_legal_informations": [
        "LAZARE INVEST IMMO",
        "<b>Siège:</b> 145 RTE DE LA GARE, 44120 VERTOU"
      ]
    },
    "raw_data": {
      "price": 834,
      "nbroom": 2,
      "surface": {
        "main": 43,
        "plot": null
      },
      "nbbedroom": 1,
      "providercity": "VERTOU",
      "property_type": "APARTMENT",
      "providerzipcode": "44120",
      "geo_id_hierarchy": [
        {},
        {}
      ],
      "distribution_type": "RENT",
      "property_type_label": "Appartement",
      "offerer_marketing_key": "15569default",
      "contact_location_enabled": false
    },
    "tracking": {
      "id": "26V1WATWTBCN",
      "city": "Bordeaux",
      "name": "classified",
      "price": 834,
      "region": "Nouvelle-Aquitaine",
      "country": "France",
      "currency": "EUR",
      "province": "Gironde",
      "zip_code": "33000",
      "client_id": "RC-111543",
      "legacy_id": "284667809",
      "list_name": "classified_detail_similars_bottom",
      "estate_type": "av_2",
      "product_type": "standard",
      "distribution_type": "1",
      "energy_certificate": "C"
    },
    "hard_facts": {
      "facts": [
        {},
        {}
      ],
      "price": {
        "value": "834 €",
        "formatted": "834 €/mois",
        "modifiers": "/mois",
        "aria_label": "834 €",
        "unit_postfix": {},
        "charges_label": "cc",
        "financial_link": {},
        "additional_information": "charges comprises"
      },
      "title": "Appartement à louer",
      "keyfacts": [
        "2 pièces",
        "1 chambre"
      ],
      "short_title": "Appartement"
    },
    "energy_class": "C",
    "card_provider": {
      "title": "Lazare Invest Immo",
      "logo_url": null,
      "subtitle": "Votre contact",
      "agency_strip": {
        "font_color": "#FFFFFF",
        "agency_color": "#903030"
      }
    },
    "legacy_tracking": {
      "id": "284667809",
      "media": 0,
      "price": 834,
      "space": 43,
      "id_duo": 284667809,
      "id_solo": 284667809,
      "nb_rooms": 2,
      "position": 0,
      "client_id": "RC-111543",
      "list_name": "detail",
      "photos_nb": 8,
      "client_type": "pro",
      "estate_type": 1,
      "nb_bedrooms": 1,
      "parent_site": "SL",
      "product_type": "estate",
      "energy_letter": "C",
      "product_variant": "classified",
      "distribution_type": "1",
      "estate_postalcode": "33000",
      "product_geolocation": "localisation_street",
      "year_of_construction": 2005
    },
    "main_description": {
      "headline": "A LOUER T2 meublé récent + option Parking",
      "description": "Au sein de la résidence QUAI 54, récente, sécurisée avec ascenseur et aux prestations de standing, retrouvez ce bel appartement T2 meublé…"
    },
    "has_a_i_enrichment": true
  },
  {
    "id": "26PFVY8KELQE",
    "cps": "26PFVY8KELQE",
    "url": "https://www.seloger.com/annonce/location/nouvelle-aquitaine/gironde-33/bordeaux-33000/26PFVY8KELQE",
    "tags": {
      "is_new": false,
      "has3_d_visit": true,
      "is_exclusive": false,
      "has_brokerage_fee": false
    },
    "type": "PROFESSIONAL",
    "brand": "seloger",
    "portal": "seloger",
    "status": "Published",
    "ab_test": {},
    "display": "classified",
    "gallery": {
      "images": [
        {},
        {}
      ],
      "floorplans": [
        {}
      ],
      "available_features": {
        "floorplans": true,
        "virtual_tours": true
      }
    },
    "location": {
      "address": {
        "city": "Bordeaux",
        "country": "France",
        "district": "Bordeaux Sud",
        "zip_code": "33800"
      },
      "is_address_published": true
    },
    "metadata": {
      "id": "26PFVY8KELQE",
      "status": {
        "status": "Ready",
        "enrichments": {}
      },
      "legacy_id": "284786205",
      "update_date": "2026-11-16T23:21:07.308Z",
      "creation_date": "2026-11-04T11:19:00Z"
    },
    "provider": {
      "address": "107 Bd Marius Vivier Merle, 69003 LYON",
      "fee_url": "https://www.oqoro.com/",
      "imprint_url": null,
      "profile_url": "example",
      "agency_strip": {
        "font_color": "#FFFFFF",
        "agency_color": "#301050"
      },
      "contact_card": {
        "title": null,
        "display": false,
        "logo_url": null,
        "subtitle": "Votre contact"
      },
      "display_links": true,
      "phone_numbers": [
        "+33100000000"
      ],
      "publisher_type": "AGENCY",
      "is_private_owner": false,
      "intermediary_card": {
        "title": "OQORO",
        "display": true,
        "logo_url": "https://cdnihddipa.cloudimg.io/3/c/8/4/3c844fd1-d5f1-4e84-b135-19fd7b9f7673.jpg?ci_seal=ed8e42de7399c6d447e553aafcbac07aa5f48376",
        "subtitle": "Proposé par une agence immobilière",
        "logo_href": "https://www.seloger.com/professionnels-immobilier/LeRDttZPtuhLuyEDWB7a2N"
      },
      "agency_legal_informations": [
        "OQORO SAS",
        "<b>Siège:</b> 107 BD MARIUS VIVIER MERLE, 69003 LYON"
      ]
    },
    "raw_data": {
      "price": 1140,
      "nbroom": 3,
      "surface": {
        "main": 68.75,
        "plot": null
      },
      "nbbedroom": 2,
      "providercity": "LYON",
      "property_type": "APARTMENT",
      "providerzipcode": "69003",
      "geo_id_hierarchy": [
        {},
        {}
      ],
      "distribution_type": "RENT",
      "property_type_label": "Appartement",
      "offerer_marketing_key": "SL3668F",
      "contact_location_enabled": false
    },
    "tracking": {
      "id": "26PFVY8KELQE",
      "city": "Bordeaux",
      "name": "classified",
      "price": 1140,
      "region": "Nouvelle-Aquitaine",
      "country": "France",
      "currency": "EUR",
      "province": "Gironde",
      "zip_code": "33800",
      "client_id": "RC-1837549",
      "legacy_id": "284786205",
      "list_name": "classified_detail_similars_bottom",
      "estate_type": "av_2",
      "product_type": "standard",
      "distribution_type": "1",
      "energy_certificate": "C"
    },
    "hard_facts": {
      "facts": [
        {},
        {}
      ],
      "price": {
        "value": "1 140 €",
        "formatted": "1 140 €/mois",
        "modifiers": "/mois",
        "aria_label": "1140 €",
        "unit_postfix": {},
        "charges_label": "cc",
        "financial_link": {},
        "additional_information": "charges comprises"
      },
      "title": "Appartement à louer",
      "keyfacts": [
        "3 pièces",
        "2 chambres"
      ],
      "short_title": "Appartement"
    },
    "energy_class": "C",
    "card_provider": {
      "title": null,
      "logo_url": null,
      "subtitle": "Votre contact",
      "agency_strip": {
        "font_color": "#FFFFFF",
        "agency_color": "#301050"
      }
    },
    "legacy_tracking": {
      "id": "284786205",
      "media": 0,
      "price": 1140,
      "space": 68.75,
      "id_duo": 284786205,
      "id_solo": 284786205,
      "nb_rooms": 3,
      "position": 0,
      "client_id": "RC-1837549",
      "list_name": "detail",
      "photos_nb": 14,
      "client_type": "pro",
      "estate_type": 1,
      "nb_bedrooms": 2,
      "parent_site": "SL",
      "product_type": "estate",
      "energy_letter": "C",
      "product_variant": "classified",
      "distribution_type": "1",
      "estate_postalcode": "33800",
      "product_geolocation": "localisation_street"
    },
    "main_description": {
      "headline": "Location d'appartement meublé",
      "description": "OQORO vous présente ce T3 meublé de 68,75 m² au 3ème étage, situé au 1 rue Malbec, 33800 Bordeaux, à quelques minutes à pied de la gare S…"
    },
    "has_a_i_enrichment": true
  }
]
```

### Response fields

| Field | Type | Description |
|---|---|---|

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Agency | Agency Rent | Agency Sale | Property | Search |
|---|---|---|---|---|---|
| cURL (Bash) | [`agency`](examples/curl/agency.sh) | [`agency-rent`](examples/curl/agency_rent.sh) | [`agency-sale`](examples/curl/agency_sale.sh) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`agency`](examples/php/agency.php) | [`agency-rent`](examples/php/agency_rent.php) | [`agency-sale`](examples/php/agency_sale.php) | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`agency`](examples/csharp/Agency.cs) | [`agency-rent`](examples/csharp/AgencyRent.cs) | [`agency-sale`](examples/csharp/AgencySale.cs) | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`agency`](examples/go/agency.go) | [`agency-rent`](examples/go/agency_rent.go) | [`agency-sale`](examples/go/agency_sale.go) | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`agency`](examples/java/AgencyExample.java) | [`agency-rent`](examples/java/AgencyRentExample.java) | [`agency-sale`](examples/java/AgencySaleExample.java) | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`agency`](examples/ruby/agency.rb) | [`agency-rent`](examples/ruby/agency_rent.rb) | [`agency-sale`](examples/ruby/agency_sale.rb) | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`agency`](examples/nodejs/agency.mjs) | [`agency-rent`](examples/nodejs/agency_rent.mjs) | [`agency-sale`](examples/nodejs/agency_sale.mjs) | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track asking prices and price drops per area.
- **Market analytics** — Measure inventory, days on market and price per m² / sqft.
- **Investment sourcing** — Detect undervalued properties as soon as they are listed.
- **Rental yield models** — Combine sale and rent listings to estimate yields.
- **Proptech products** — Power portals, valuation tools and alerts with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — SeLoger plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape SeLoger?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/seloger/agency` **300**, `/v2/seloger/agency/rent` **300**, `/v2/seloger/agency/sale` **300**, `/v2/seloger/property` **300**, `/v2/seloger/search` **300**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the SeLoger API return?

Each endpoint returns structured JSON: **SeLoger Agency** — `id`, `url`, `logo`, `logo.alt`, `logo.src`, `name`; **SeLoger Agency Rent** — `results[]`, `results[].id`, `results[].cps`, `results[].url`, `results[].tags`, `results[].type`; **SeLoger Agency Sale** — `results[]`, `results[].id`, `results[].cps`, `results[].url`, `results[].tags`, `results[].type`; **SeLoger Property** — `id`, `seo`, `seo.head_info`, `seo.breadcrumb`, `tags`, `tags.is_new`.

### How do I paginate SeLoger results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Apartments Scraper API](https://github.com/piloterr/apartments-scraper)
- [Argenprop Scraper API](https://github.com/piloterr/argenprop-scraper)
- [Centris Scraper API](https://github.com/piloterr/centris-scraper)
- [Daft Scraper API](https://github.com/piloterr/daft-scraper)
- [Domain.com.au Scraper API](https://github.com/piloterr/domaincomau-scraper)
- [Fotocasa Scraper API](https://github.com/piloterr/fotocasa-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>SeLoger is a trademark of its respective owner. This repository is not affiliated with or endorsed by SeLoger. Examples are released under the MIT license.</sub>

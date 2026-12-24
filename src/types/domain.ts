import type { Database } from "@/types/database";

export type Tables<T extends keyof Database["public"]["Tables"]> =
  Database["public"]["Tables"][T]["Row"];
export type Inserts<T extends keyof Database["public"]["Tables"]> =
  Database["public"]["Tables"][T]["Insert"];
export type Updates<T extends keyof Database["public"]["Tables"]> =
  Database["public"]["Tables"][T]["Update"];

export type BusinessSettings = Tables<"business_settings">;
export type Branch = Tables<"branches">;
export type Profile = Tables<"profiles">;
export type Category = Tables<"categories">;
export type Product = Tables<"products">;
export type Order = Tables<"orders">;
export type OrderItem = Tables<"order_items">;

export type UserRole = Database["public"]["Enums"]["user_role"];
export type FulfilmentType = Database["public"]["Enums"]["fulfilment_type"];
export type OrderStatus = Database["public"]["Enums"]["order_status"];

export interface ProductWithCategory extends Product {
  categories: Pick<Category, "id" | "name" | "slug"> | null;
}

export interface OrderWithItems extends Order {
  branches: Pick<Branch, "id" | "name" | "address" | "phone" | "whatsapp_number"> | null;
  order_items: OrderItem[];
}

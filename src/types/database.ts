export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "17.2"
  }
  public: {
    Tables: {
      branches: {
        Row: {
          address: string
          closing_time: string
          created_at: string
          id: string
          is_active: boolean
          name: string
          opening_time: string
          phone: string
          updated_at: string
          whatsapp_number: string
        }
        ComputedFields: never
        Insert: {
          address: string
          closing_time?: string
          created_at?: string
          id?: string
          is_active?: boolean
          name: string
          opening_time?: string
          phone: string
          updated_at?: string
          whatsapp_number: string
        }
        Update: {
          address?: string
          closing_time?: string
          created_at?: string
          id?: string
          is_active?: boolean
          name?: string
          opening_time?: string
          phone?: string
          updated_at?: string
          whatsapp_number?: string
        }
        Relationships: []
      }
      business_settings: {
        Row: {
          business_name: string
          created_at: string
          currency_code: string
          default_delivery_fee_npr: number
          description: string
          email: string | null
          id: string
          logo_url: string | null
          primary_phone: string
          tagline: string
          updated_at: string
          whatsapp_number: string
        }
        ComputedFields: never
        Insert: {
          business_name: string
          created_at?: string
          currency_code?: string
          default_delivery_fee_npr?: number
          description?: string
          email?: string | null
          id?: string
          logo_url?: string | null
          primary_phone?: string
          tagline?: string
          updated_at?: string
          whatsapp_number?: string
        }
        Update: {
          business_name?: string
          created_at?: string
          currency_code?: string
          default_delivery_fee_npr?: number
          description?: string
          email?: string | null
          id?: string
          logo_url?: string | null
          primary_phone?: string
          tagline?: string
          updated_at?: string
          whatsapp_number?: string
        }
        Relationships: []
      }
      categories: {
        Row: {
          created_at: string
          description: string | null
          id: string
          is_active: boolean
          name: string
          slug: string
          sort_order: number
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          description?: string | null
          id?: string
          is_active?: boolean
          name: string
          slug: string
          sort_order?: number
          updated_at?: string
        }
        Update: {
          created_at?: string
          description?: string | null
          id?: string
          is_active?: boolean
          name?: string
          slug?: string
          sort_order?: number
          updated_at?: string
        }
        Relationships: []
      }
      order_items: {
        Row: {
          created_at: string
          id: string
          line_total_npr: number
          order_id: string
          product_id: string
          product_name_snapshot: string
          quantity: number
          unit_price_npr: number
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          id?: string
          line_total_npr: number
          order_id: string
          product_id: string
          product_name_snapshot: string
          quantity: number
          unit_price_npr: number
        }
        Update: {
          created_at?: string
          id?: string
          line_total_npr?: number
          order_id?: string
          product_id?: string
          product_name_snapshot?: string
          quantity?: number
          unit_price_npr?: number
        }
        Relationships: [
          {
            foreignKeyName: "order_items_order_id_fkey"
            columns: ["order_id"]
            isOneToOne: false
            referencedRelation: "orders"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "order_items_product_id_fkey"
            columns: ["product_id"]
            isOneToOne: false
            referencedRelation: "products"
            referencedColumns: ["id"]
          },
        ]
      }
      orders: {
        Row: {
          admin_note: string | null
          branch_id: string
          created_at: string
          customer_name: string
          customer_note: string | null
          customer_phone: string
          delivery_address: string | null
          delivery_fee_npr: number
          fulfilment_type: Database["public"]["Enums"]["fulfilment_type"]
          id: string
          idempotency_key: string | null
          reference_code: string
          requested_for: string | null
          status: Database["public"]["Enums"]["order_status"]
          subtotal_npr: number
          total_npr: number
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          admin_note?: string | null
          branch_id: string
          created_at?: string
          customer_name: string
          customer_note?: string | null
          customer_phone: string
          delivery_address?: string | null
          delivery_fee_npr?: number
          fulfilment_type: Database["public"]["Enums"]["fulfilment_type"]
          id?: string
          idempotency_key?: string | null
          reference_code?: string
          requested_for?: string | null
          status?: Database["public"]["Enums"]["order_status"]
          subtotal_npr: number
          total_npr: number
          updated_at?: string
        }
        Update: {
          admin_note?: string | null
          branch_id?: string
          created_at?: string
          customer_name?: string
          customer_note?: string | null
          customer_phone?: string
          delivery_address?: string | null
          delivery_fee_npr?: number
          fulfilment_type?: Database["public"]["Enums"]["fulfilment_type"]
          id?: string
          idempotency_key?: string | null
          reference_code?: string
          requested_for?: string | null
          status?: Database["public"]["Enums"]["order_status"]
          subtotal_npr?: number
          total_npr?: number
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "orders_branch_id_fkey"
            columns: ["branch_id"]
            isOneToOne: false
            referencedRelation: "branches"
            referencedColumns: ["id"]
          },
        ]
      }
      products: {
        Row: {
          category_id: string
          compare_at_price_npr: number | null
          created_at: string
          description: string
          id: string
          image_url: string | null
          is_available: boolean
          is_featured: boolean
          name: string
          preparation_minutes: number | null
          price_npr: number
          slug: string
          stock_quantity: number | null
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          category_id: string
          compare_at_price_npr?: number | null
          created_at?: string
          description?: string
          id?: string
          image_url?: string | null
          is_available?: boolean
          is_featured?: boolean
          name: string
          preparation_minutes?: number | null
          price_npr: number
          slug: string
          stock_quantity?: number | null
          updated_at?: string
        }
        Update: {
          category_id?: string
          compare_at_price_npr?: number | null
          created_at?: string
          description?: string
          id?: string
          image_url?: string | null
          is_available?: boolean
          is_featured?: boolean
          name?: string
          preparation_minutes?: number | null
          price_npr?: number
          slug?: string
          stock_quantity?: number | null
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "products_category_id_fkey"
            columns: ["category_id"]
            isOneToOne: false
            referencedRelation: "categories"
            referencedColumns: ["id"]
          },
        ]
      }
      profiles: {
        Row: {
          branch_id: string | null
          created_at: string
          full_name: string
          id: string
          role: Database["public"]["Enums"]["user_role"]
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          branch_id?: string | null
          created_at?: string
          full_name?: string
          id: string
          role?: Database["public"]["Enums"]["user_role"]
          updated_at?: string
        }
        Update: {
          branch_id?: string | null
          created_at?: string
          full_name?: string
          id?: string
          role?: Database["public"]["Enums"]["user_role"]
          updated_at?: string
        }
        Relationships: [
          {
            foreignKeyName: "profiles_branch_id_fkey"
            columns: ["branch_id"]
            isOneToOne: false
            referencedRelation: "branches"
            referencedColumns: ["id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      generate_order_reference_code: {
        Args: Record<PropertyKey, never>
        Returns: string
      }
      is_admin: { Args: Record<PropertyKey, never>; Returns: boolean }
      is_staff_for_branch: {
        Args: { target_branch_id: string }
        Returns: boolean
      }
    }
    Enums: {
      fulfilment_type: "pickup" | "delivery"
      order_status:
        | "pending"
        | "confirmed"
        | "preparing"
        | "ready"
        | "completed"
        | "cancelled"
      user_role: "admin" | "staff"
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {
      fulfilment_type: ["pickup", "delivery"],
      order_status: [
        "pending",
        "confirmed",
        "preparing",
        "ready",
        "completed",
        "cancelled",
      ],
      user_role: ["admin", "staff"],
    },
  },
} as const

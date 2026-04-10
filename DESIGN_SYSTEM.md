# InsureClaim Dashboard - Light Blue Color System

## Color Palette

### Core Colors
- **Page Background**: `#E3F2FD` - Lightest blue, used for entire page background
- **Card Border**: `#BBDEFB` - Used for card borders and dividers
- **Accent Light**: `#90CAF9` - Light accent for secondary elements
- **Primary**: `#42A5F5` - Primary accent color for left borders and highlights
- **Sidebar**: `#1E88E5` - Primary action color for buttons and navigation
- **Dark Text**: `#0D47A1` - Primary text color
- **Hero Deep**: `#1565C0` - Deep blue for hero gradients
- **Card Surface**: `#FFFFFF` - White background for cards

### Semantic Colors
- **Success**: `#10B981` - Green for active/success states
- **Warning**: `#F59E0B` - Amber for warnings
- **Error**: `#FFEBEE` - Very light red for expired badge backgrounds
- **Error Text**: `#C62828` - Dark red for expired badge text

## Component Styling

### 1. Page Background
- Entire page uses `#E3F2FD` (lightest blue)
- All cards sit on top as white surfaces with `#BBDEFB` borders

### 2. Hero Banner
- **Gradient**: `#1565C0` to `#0D47A1` (linear gradient)
- **Text**: White for user name and subtitle
- **CTA Button**: White background with `#1565C0` label text
- **Decoration**: Light blue semi-transparent circle/wave on the right

### 3. Sidebar
- **Background**: `#1E88E5`
- **Logo & Labels**: White text
- **Active Item**: `#FFFFFF22` (semi-transparent white pill)
- **Inactive Items**: 70% white opacity
- **Bottom Divider**: `#90CAF9` (thin divider)

### 4. Policy Cards
- **Background**: White (`#FFFFFF`)
- **Left Border**: `#42A5F5` (4px width)
- **Card Border**: `#BBDEFB` (1px on other sides)
- **Progress Bar Fill**: Gradient from `#90CAF9` to `#1565C0`
- **Progress Bar Track**: `#BBDEFB`
- **"Raise Claim" Button**: Filled `#1E88E5` with white label, rounded corners

### 5. Stats Bar
- **Chip Background**: `#E3F2FD`
- **Icon Color**: `#1E88E5`
- **Number**: Bold `#0D47A1`
- **Label**: Muted `#90CAF9`
- **Border**: `#BBDEFB`

### 6. Status Badges
- **Active Badge**: 
  - Background: `#E3F2FD`
  - Text: `#42A5F5`
  - Dot: `#42A5F5` (pulsing animation)
- **Expired Badge**: 
  - Background: `#FFEBEE` (very light red)
  - Text: `#C62828` (dark red)
  - Dot: `#C62828` (static)

### 7. Top App Bar
- **Background**: Pure white (`#FFFFFF`)
- **Bottom Border**: `#BBDEFB`
- **Search Bar Fill**: `#E3F2FD`
- **Bell Icon**: `#1E88E5`
- **User Avatar Background**: `#1565C0` with white initials

## Updated Files

1. **lib/config/theme.dart** - Complete color system overhaul
2. **lib/widgets/policy_card.dart** - New card design with left border accent
3. **lib/widgets/ripple_button.dart** - Updated button gradients
4. **lib/widgets/primary_button.dart** - Updated button styling
5. **lib/widgets/animated_text_field.dart** - Updated input field colors
6. **lib/screens/auth/login_screen.dart** - Hero banner with gradient and decoration
7. **lib/screens/home/home_screen.dart** - Dashboard with new color system

## Key Design Features

- **Strict Color Adherence**: All colors follow the defined palette exclusively
- **Pulsing Active Badge**: Active status badges have a pulsing dot animation
- **Light Blue Consistency**: The entire interface maintains a cohesive light blue theme
- **White Card Surfaces**: Cards stand out against the light blue background
- **Gradient Accents**: Strategic use of gradients for depth and visual hierarchy
- **Accessibility**: High contrast between text and backgrounds for readability

//
//  LandingPage.swift
//  AgriSense
//
//  Created by Abuzar Siddiqui on 29/12/25.
//

import SwiftUI
import CoreLocation

struct HomePage: View {
    @State private var location: String = "Detecting location..."
    @State private var showProfile: Bool = false
    
    var body: some View {
        TabView {
            // Tab 1: Scan Crop Disease (Primary)
            ScanDiseaseView(location: $location, showProfile: $showProfile)
                .tabItem {
                    Label("Scan", systemImage: "camera.fill")
                }
            
            // Tab 2: Crop Recommendation
            CropRecommendationView(location: $location, showProfile: $showProfile)
                .tabItem {
                    Label("Crops", systemImage: "leaf.fill")
                }
            
            // Tab 3: Weather Advisory
            WeatherAdvisoryView(location: $location, showProfile: $showProfile)
                .tabItem {
                    Label("Weather", systemImage: "cloud.sun.fill")
                }
        }
        .accentColor(.green)
        .onAppear {
            // Simulate location detection
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                location = "Punjab, India"
            }
        }
    }
}

// MARK: - Scan Crop Disease Tab
struct ScanDiseaseView: View {
    @Binding var location: String
    @Binding var showProfile: Bool
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.green.opacity(0.1),
                    Color.white
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HeaderView(location: $location, showProfile: $showProfile)
                
                Spacer()
                
                // Main Content
                VStack(spacing: 24) {
                    // Camera Icon
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.green.opacity(0.2), Color.green.opacity(0.1)]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 180, height: 180)
                        
                        Image(systemName: "camera.fill")
                            .font(.system(size: 80))
                            .foregroundColor(.green)
                    }
                    
                    VStack(spacing: 12) {
                        Text("Scan Crop Disease")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.primary)
                        
                        Text("Take a photo of your crop to detect diseases instantly using AI")
                            .font(.system(size: 16))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    
                    // Action Button
                    Button(action: {
                        // Scan action
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "camera.fill")
                                .font(.system(size: 20, weight: .semibold))
                            Text("Start Scanning")
                                .font(.system(size: 18, weight: .semibold))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [Color.green.opacity(0.8), Color.green]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                        .shadow(color: Color.green.opacity(0.3), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, 40)
                    .padding(.top, 20)
                }
                
                Spacer()
            }
        }
    }
}

// MARK: - Crop Recommendation Tab
struct CropRecommendationView: View {
    @Binding var location: String
    @Binding var showProfile: Bool
    
    let recommendations = [
        CropCard(name: "Wheat", season: "Winter", yield: "High", icon: "🌾"),
        CropCard(name: "Rice", season: "Monsoon", yield: "Medium", icon: "🌾"),
        CropCard(name: "Cotton", season: "Summer", yield: "High", icon: "🌱"),
        CropCard(name: "Maize", season: "All Season", yield: "Medium", icon: "��")
    ]
    
    var body: some View {
        ZStack {
            // Background
            Color.green.opacity(0.03)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HeaderView(location: $location, showProfile: $showProfile)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Title Section
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Crop Recommendations")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.primary)
                            
                            Text("Best crops for your region and season")
                                .font(.system(size: 16))
                                .foregroundColor(.secondary)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        
                        // Crop Cards
                        VStack(spacing: 12) {
                            ForEach(recommendations) { crop in
                                CropRecommendationCard(crop: crop)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.bottom, 24)
                }
            }
        }
    }
}

struct CropCard: Identifiable {
    let id = UUID()
    let name: String
    let season: String
    let yield: String
    let icon: String
}

struct CropRecommendationCard: View {
    let crop: CropCard
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon
            Text(crop.icon)
                .font(.system(size: 40))
                .frame(width: 70, height: 70)
                .background(Color.green.opacity(0.1))
                .cornerRadius(12)
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                Text(crop.name)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.primary)
                
                HStack(spacing: 16) {
                    Label(crop.season, systemImage: "calendar")
                        .font(.system(size: 14))
                        .foregroundColor(.secondary)
                    
                    Label(crop.yield, systemImage: "chart.bar.fill")
                        .font(.system(size: 14))
                        .foregroundColor(.green)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.secondary.opacity(0.5))
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

// MARK: - Weather Advisory Tab
struct WeatherAdvisoryView: View {
    @Binding var location: String
    @Binding var showProfile: Bool
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.blue.opacity(0.1),
                    Color.white
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HeaderView(location: $location, showProfile: $showProfile)
                
                ScrollView {
                    VStack(spacing: 20) {
                        // Current Weather Card
                        VStack(spacing: 16) {
                            HStack {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Today's Weather")
                                        .font(.system(size: 24, weight: .bold))
                                        .foregroundColor(.primary)
                                    
                                    Text("Perfect for farming")
                                        .font(.system(size: 16))
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                            }
                            
                            // Weather Display
                            HStack(spacing: 40) {
                                VStack(spacing: 8) {
                                    Image(systemName: "sun.max.fill")
                                        .font(.system(size: 60))
                                        .foregroundColor(.orange)
                                    
                                    Text("28°C")
                                        .font(.system(size: 48, weight: .bold))
                                        .foregroundColor(.primary)
                                    
                                    Text("Sunny")
                                        .font(.system(size: 18))
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                VStack(alignment: .leading, spacing: 12) {
                                    WeatherDetailRow(icon: "drop.fill", label: "Humidity", value: "65%", color: .blue)
                                    WeatherDetailRow(icon: "wind", label: "Wind", value: "12 km/h", color: .cyan)
                                    WeatherDetailRow(icon: "cloud.rain.fill", label: "Rain", value: "0%", color: .gray)
                                }
                            }
                            .padding(.vertical, 10)
                        }
                        .padding(24)
                        .background(Color.white)
                        .cornerRadius(20)
                        .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
                        
                        // Farming Advisory
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Farming Advisory")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.primary)
                            
                            AdvisoryCard(
                                icon: "checkmark.circle.fill",
                                title: "Good for irrigation",
                                description: "Weather conditions are favorable",
                                color: .green
                            )
                            
                            AdvisoryCard(
                                icon: "sun.max.fill",
                                title: "High UV Index",
                                description: "Use sun protection while working",
                                color: .orange
                            )
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.vertical, 20)
                }
            }
        }
    }
}

struct WeatherDetailRow: View {
    let icon: String
    let label: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(color)
                .frame(width: 24)
            
            Text(label)
                .font(.system(size: 15))
                .foregroundColor(.secondary)
            
            Spacer()
            
            Text(value)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.primary)
        }
    }
}

struct AdvisoryCard: View {
    let icon: String
    let title: String
    let description: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(color)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                
                Text(description)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

// MARK: - Shared Header Component
struct HeaderView: View {
    @Binding var location: String
    @Binding var showProfile: Bool
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text("Hello Farmer 👋")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.primary)
                
                HStack(spacing: 6) {
                    Image(systemName: "location.fill")
                        .font(.system(size: 14))
                        .foregroundColor(.green)
                    Text(location)
                        .font(.system(size: 16))
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            // Profile Button
            Button(action: {
                showProfile = true
            }) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [Color.green.opacity(0.8), Color.green]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 50, height: 50)
                    
                    Image(systemName: "person.fill")
                        .font(.system(size: 22))
                        .foregroundColor(.white)
                }
                .shadow(color: Color.green.opacity(0.3), radius: 5, x: 0, y: 2)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 20)
        .padding(.bottom, 10)
        .sheet(isPresented: $showProfile) {
            ProfileView()
        }
    }
}

// MARK: - Profile View
struct ProfileView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.green.opacity(0.05),
                        Color.white
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Profile Header
                        VStack(spacing: 16) {
                            // Profile Picture
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [Color.green.opacity(0.8), Color.green]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 100, height: 100)
                                
                                Image(systemName: "person.fill")
                                    .font(.system(size: 50))
                                    .foregroundColor(.white)
                            }
                            .shadow(color: Color.green.opacity(0.3), radius: 10, x: 0, y: 5)
                            
                            VStack(spacing: 6) {
                                Text("Farmer Name")
                                    .font(.system(size: 26, weight: .bold))
                                    .foregroundColor(.primary)
                                
                                Text("Punjab, India")
                                    .font(.system(size: 16))
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.top, 20)
                        
                        // User Details Cards
                        VStack(spacing: 12) {
                            ProfileDetailCard(
                                icon: "envelope.fill",
                                title: "Email",
                                value: "farmer@agrisense.com",
                                color: .green
                            )
                            
                            ProfileDetailCard(
                                icon: "phone.fill",
                                title: "Phone",
                                value: "+91 98765 43210",
                                color: .blue
                            )
                            
                            ProfileDetailCard(
                                icon: "map.fill",
                                title: "Farm Location",
                                value: "Punjab, India",
                                color: .orange
                            )
                            
                            ProfileDetailCard(
                                icon: "leaf.fill",
                                title: "Primary Crop",
                                value: "Wheat & Rice",
                                color: .green
                            )
                            
                            ProfileDetailCard(
                                icon: "chart.bar.fill",
                                title: "Farm Area",
                                value: "10 Acres",
                                color: .purple
                            )
                            
                            ProfileDetailCard(
                                icon: "calendar",
                                title: "Member Since",
                                value: "January 2025",
                                color: .red
                            )
                        }
                        .padding(.horizontal, 20)
                        
                        // Action Buttons
                        VStack(spacing: 12) {
                            Button(action: {
                                // Edit profile action
                            }) {
                                HStack {
                                    Image(systemName: "pencil")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("Edit Profile")
                                        .font(.system(size: 16, weight: .semibold))
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.green)
                                .cornerRadius(12)
                            }
                            
                            Button(action: {
                                // Settings action
                            }) {
                                HStack {
                                    Image(systemName: "gearshape.fill")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("Settings")
                                        .font(.system(size: 16, weight: .semibold))
                                }
                                .foregroundColor(.primary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.green.opacity(0.3), lineWidth: 1)
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 24)
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
    }
}

struct ProfileDetailCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(color.opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(color)
            }
            
            // Content
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                
                Text(value)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
            }
            
            Spacer()
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    HomePage()
}

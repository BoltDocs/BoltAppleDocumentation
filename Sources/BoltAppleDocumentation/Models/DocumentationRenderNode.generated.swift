//
// Copyright (C) 2026 Bolt Contributors
//
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/
//

import Foundation

// MARK: - IntroRenderSection
public struct IntroRenderSection: Codable {
    public let backgroundImage: String?
    public let content: [RenderBlockContent]?
    public let estimatedTimeInMinutes: Int?
    public let kind: IntroRenderSectionKind
    public let title: String

    public init(backgroundImage: String?, content: [RenderBlockContent]?, estimatedTimeInMinutes: Int?, kind: IntroRenderSectionKind, title: String) {
        self.backgroundImage = backgroundImage
        self.content = content
        self.estimatedTimeInMinutes = estimatedTimeInMinutes
        self.kind = kind
        self.title = title
    }
}

// MARK: - Tab
public struct Tab: Codable {
    public let content: [RenderBlockContent]
    public let title: String

    public init(content: [RenderBlockContent], title: String) {
        self.content = content
        self.title = title
    }
}

// MARK: - Definition
public struct Definition: Codable {
    public let content: [RenderBlockContent]

    public init(content: [RenderBlockContent]) {
        self.content = content
    }
}

// MARK: - ListItemClass
public struct ListItemClass: Codable {
    public let checked: Bool?
    public let content: [RenderBlockContent]?
    public let definition: Definition?
    public let term: Term?

    public init(checked: Bool?, content: [RenderBlockContent]?, definition: Definition?, term: Term?) {
        self.checked = checked
        self.content = content
        self.definition = definition
        self.term = term
    }
}

public enum Item: Codable {
    case listItemClass(ListItemClass)
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(String.self) {
            self = .string(x)
            return
        }
        if let x = try? container.decode(ListItemClass.self) {
            self = .listItemClass(x)
            return
        }
        throw DecodingError.typeMismatch(Item.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for Item"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .listItemClass(let x):
            try container.encode(x)
        case .string(let x):
            try container.encode(x)
        }
    }
}

// MARK: - Column
public struct Column: Codable {
    public let content: [RenderBlockContent]
    public let size: Int

    public init(content: [RenderBlockContent], size: Int) {
        self.content = content
        self.size = size
    }
}

// MARK: - RenderBlockContent
public struct RenderBlockContent: Codable {
    public let content: [RenderBlockContent]?
    public let kind: RenderBlockContentKind?
    public let layout: Layout?
    public let media: String?
    public let mediaPosition: MediaPosition?
    public let columns: [Column]?
    public let numberOfColumns: Int?
    public let type: RenderBlockContentType?
    public let tabs: [Tab]?
    public let identifier: String?
    public let metadata: RenderContentMetadata?
    public let name: String?
    public let style: RenderBlockContentStyle?
    public let inlineContent: [RenderInlineContent]?
    public let items: [Item]?
    public let anchor: String?
    public let level: Int?
    public let text: String?
    public let code: Syntax?
    public let copyToClipboard: Bool?
    public let lineAnnotations: [LineAnnotation]?
    public let showLineNumbers: Bool?
    public let syntax: String?
    public let wrap, start: Int?
    public let alignments: [Alignment]?
    /// Additional data that can be applied per-cell. Property keys have the pattern 'X_Y', where
    /// X is the numerical row index and Y is the numerical column index, both starting from zero.
    public let extendedData: [String: TableExtendedData]?
    public let header: Header?
    public let rows: [[[RenderBlockContent]]]?
    public let caption: [RenderBlockContent]?
    public let runtimePreview: String?
    public let request, response: CodeExample?
    public let summary: [RenderBlockContent]?
    public let example: CodeExample?
    public let head: [RenderBlockContent]?

    public init(content: [RenderBlockContent]?, kind: RenderBlockContentKind?, layout: Layout?, media: String?, mediaPosition: MediaPosition?, columns: [Column]?, numberOfColumns: Int?, type: RenderBlockContentType?, tabs: [Tab]?, identifier: String?, metadata: RenderContentMetadata?, name: String?, style: RenderBlockContentStyle?, inlineContent: [RenderInlineContent]?, items: [Item]?, anchor: String?, level: Int?, text: String?, code: Syntax?, copyToClipboard: Bool?, lineAnnotations: [LineAnnotation]?, showLineNumbers: Bool?, syntax: String?, wrap: Int?, start: Int?, alignments: [Alignment]?, extendedData: [String: TableExtendedData]?, header: Header?, rows: [[[RenderBlockContent]]]?, caption: [RenderBlockContent]?, runtimePreview: String?, request: CodeExample?, response: CodeExample?, summary: [RenderBlockContent]?, example: CodeExample?, head: [RenderBlockContent]?) {
        self.content = content
        self.kind = kind
        self.layout = layout
        self.media = media
        self.mediaPosition = mediaPosition
        self.columns = columns
        self.numberOfColumns = numberOfColumns
        self.type = type
        self.tabs = tabs
        self.identifier = identifier
        self.metadata = metadata
        self.name = name
        self.style = style
        self.inlineContent = inlineContent
        self.items = items
        self.anchor = anchor
        self.level = level
        self.text = text
        self.code = code
        self.copyToClipboard = copyToClipboard
        self.lineAnnotations = lineAnnotations
        self.showLineNumbers = showLineNumbers
        self.syntax = syntax
        self.wrap = wrap
        self.start = start
        self.alignments = alignments
        self.extendedData = extendedData
        self.header = header
        self.rows = rows
        self.caption = caption
        self.runtimePreview = runtimePreview
        self.request = request
        self.response = response
        self.summary = summary
        self.example = example
        self.head = head
    }
}

// MARK: - Term
public struct Term: Codable {
    public let inlineContent: [RenderInlineContent]

    public init(inlineContent: [RenderInlineContent]) {
        self.inlineContent = inlineContent
    }
}

// MARK: - RenderContentMetadata
public struct RenderContentMetadata: Codable {
    public let abstract: [RenderInlineContent]?
    public let anchor, deviceFrame, title: String?

    public init(abstract: [RenderInlineContent]?, anchor: String?, deviceFrame: String?, title: String?) {
        self.abstract = abstract
        self.anchor = anchor
        self.deviceFrame = deviceFrame
        self.title = title
    }
}

// MARK: - RenderInlineContent
public struct RenderInlineContent: Codable {
    public let text: String?
    public let type: RenderInlineContentType
    public let inlineContent: [RenderInlineContent]?
    public let code, identifier: String?
    public let isActive: Bool?
    public let overridingTitle: String?
    public let overridingTitleInlineContent: [RenderInlineContent]?
    public let metadata: RenderContentMetadata?
    public let destination, title: String?

    public init(text: String?, type: RenderInlineContentType, inlineContent: [RenderInlineContent]?, code: String?, identifier: String?, isActive: Bool?, overridingTitle: String?, overridingTitleInlineContent: [RenderInlineContent]?, metadata: RenderContentMetadata?, destination: String?, title: String?) {
        self.text = text
        self.type = type
        self.inlineContent = inlineContent
        self.code = code
        self.identifier = identifier
        self.isActive = isActive
        self.overridingTitle = overridingTitle
        self.overridingTitleInlineContent = overridingTitleInlineContent
        self.metadata = metadata
        self.destination = destination
        self.title = title
    }
}

public enum RenderInlineContentType: String, Codable {
    case text = "text"
    case emphasis = "emphasis"
    case italic = "italic"
    case strong = "strong"
    case codeVoice = "codeVoice"
    case reference = "reference"
    case image = "image"
    case inlineHead = "inlineHead"
    case newTerm = "newTerm"
    case superscript = "superscript"
    case link = "link"
    case typeSubscript = "subscript"
    case strikethrough = "strikethrough"
}

public enum Alignment: String, Codable {
    case alignmentLeft = "left"
    case alignmentRight = "right"
    case center = "center"
    case unset = "unset"
}

public enum Syntax: Codable {
    case string(String)
    case stringArray([String])
    case null

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode([String].self) {
            self = .stringArray(x)
            return
        }
        if let x = try? container.decode(String.self) {
            self = .string(x)
            return
        }
        if container.decodeNil() {
            self = .null
            return
        }
        throw DecodingError.typeMismatch(Syntax.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for Syntax"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let x):
            try container.encode(x)
        case .stringArray(let x):
            try container.encode(x)
        case .null:
            try container.encodeNil()
        }
    }
}

// MARK: - CodeExample
public struct CodeExample: Codable {
    public let content: [CodeExampleContent]
    public let syntax: String?

    public init(content: [CodeExampleContent], syntax: String?) {
        self.content = content
        self.syntax = syntax
    }
}

// MARK: - CodeExampleContent
public struct CodeExampleContent: Codable {
    public let code: [String]
    public let collapsible: Bool

    public init(code: [String], collapsible: Bool) {
        self.code = code
        self.collapsible = collapsible
    }
}

// MARK: - TableExtendedData
public struct TableExtendedData: Codable {
    public let colspan, rowspan: Int?

    public init(colspan: Int?, rowspan: Int?) {
        self.colspan = colspan
        self.rowspan = rowspan
    }
}

public enum Header: String, Codable {
    case row = "row"
    case column = "column"
    case both = "both"
    case none = "none"
}

public enum RenderBlockContentKind: String, Codable {
    case fullWidth = "fullWidth"
    case contentAndMedia = "contentAndMedia"
    case columns = "columns"
}

public enum Layout: String, Codable {
    case horizontal = "horizontal"
    case vertical = "vertical"
}

// MARK: - LineAnnotation
public struct LineAnnotation: Codable {
    public let range: [Position]
    public let style: LineAnnotationStyle

    public init(range: [Position], style: LineAnnotationStyle) {
        self.range = range
        self.style = style
    }
}

// MARK: - Position
public struct Position: Codable {
    public let character: Int?
    public let line: Int

    public init(character: Int?, line: Int) {
        self.character = character
        self.line = line
    }
}

public enum LineAnnotationStyle: String, Codable {
    case highlight = "highlight"
    case strikeout = "strikeout"
}

public enum MediaPosition: String, Codable {
    case leading = "leading"
    case trailing = "trailing"
}

public enum RenderBlockContentStyle: String, Codable {
    case important = "important"
    case note = "note"
    case tip = "tip"
    case warning = "warning"
    case experiment = "experiment"
    case list = "list"
    case compactGrid = "compactGrid"
    case detailedGrid = "detailedGrid"
}

public enum RenderBlockContentType: String, Codable {
    case row = "row"
    case tabNavigator = "tabNavigator"
    case video = "video"
    case thematicBreak = "thematicBreak"
    case aside = "aside"
    case small = "small"
    case links = "links"
    case heading = "heading"
    case codeListing = "codeListing"
    case paragraph = "paragraph"
    case orderedList = "orderedList"
    case unorderedList = "unorderedList"
    case table = "table"
    case step = "step"
    case endpointExample = "endpointExample"
    case dictionaryExample = "dictionaryExample"
    case termList = "termList"
    case overviewCard = "overviewCard"
}

public enum IntroRenderSectionKind: String, Codable {
    case hero = "hero"
    case intro = "intro"
}

// MARK: - ArticleBodyRenderSection
public struct ArticleBodyRenderSection: Codable {
    public let content: [RenderBlockContent]
    public let kind: ArticleBodyRenderSectionKind

    public init(content: [RenderBlockContent], kind: ArticleBodyRenderSectionKind) {
        self.content = content
        self.kind = kind
    }
}

public enum ArticleBodyRenderSectionKind: String, Codable {
    case articleBody = "articleBody"
}

// MARK: - CallToActionRenderSection
public struct CallToActionRenderSection: Codable {
    public let abstract: [RenderInlineContent]?
    public let action: RenderInlineContent
    public let featuredEyebrow: String?
    public let kind: CallToActionRenderSectionKind
    public let media: String?
    public let title: String

    public init(abstract: [RenderInlineContent]?, action: RenderInlineContent, featuredEyebrow: String?, kind: CallToActionRenderSectionKind, media: String?, title: String) {
        self.abstract = abstract
        self.action = action
        self.featuredEyebrow = featuredEyebrow
        self.kind = kind
        self.media = media
        self.title = title
    }
}

public enum CallToActionRenderSectionKind: String, Codable {
    case callToAction = "callToAction"
}

// MARK: - TasksSection
public struct TasksSection: Codable {
    public let kind: TasksSectionKind
    public let tasks: [Task]

    public init(kind: TasksSectionKind, tasks: [Task]) {
        self.kind = kind
        self.tasks = tasks
    }
}

public enum TasksSectionKind: String, Codable {
    case tasks = "tasks"
}

// MARK: - Task
public struct Task: Codable {
    public let anchor: String
    public let contentSection: [ContentLayout]
    public let stepsSection: [RenderBlockContent]
    public let title: String

    public init(anchor: String, contentSection: [ContentLayout], stepsSection: [RenderBlockContent], title: String) {
        self.anchor = anchor
        self.contentSection = contentSection
        self.stepsSection = stepsSection
        self.title = title
    }
}

public enum ContentLayout: Codable {
    case columns(Columns)
    case contentAndMedia(ContentAndMedia)
    case fullWidth(FullWidth)

    private enum CodingKeys: String, CodingKey {
        case discriminator = "kind"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        switch try container.decode(String.self, forKey: .discriminator) {
        case "fullWidth":
            self = .fullWidth(try FullWidth(from: decoder))
        case "contentAndMedia":
            self = .contentAndMedia(try ContentAndMedia(from: decoder))
        case "columns":
            self = .columns(try Columns(from: decoder))
        default:
            throw DecodingError.typeMismatch(ContentLayout.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ContentLayout"))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .columns(let x):
            try container.encode(x)
        case .contentAndMedia(let x):
            try container.encode(x)
        case .fullWidth(let x):
            try container.encode(x)
        }
    }
}

// MARK: - FullWidth
public struct FullWidth: Codable {
    public let content: [RenderBlockContent]
    public let kind: FullWidthKind

    public init(content: [RenderBlockContent], kind: FullWidthKind) {
        self.content = content
        self.kind = kind
    }
}

public enum FullWidthKind: String, Codable {
    case fullWidth = "fullWidth"
}

// MARK: - ContentAndMedia
public struct ContentAndMedia: Codable {
    public let content: [RenderBlockContent]
    public let kind: ContentAndMediaKind
    public let layout: Layout?
    public let media: String
    public let mediaPosition: MediaPosition

    public init(content: [RenderBlockContent], kind: ContentAndMediaKind, layout: Layout?, media: String, mediaPosition: MediaPosition) {
        self.content = content
        self.kind = kind
        self.layout = layout
        self.media = media
        self.mediaPosition = mediaPosition
    }
}

public enum ContentAndMediaKind: String, Codable {
    case contentAndMedia = "contentAndMedia"
}

// MARK: - Columns
public struct Columns: Codable {
    public let content: [RenderBlockContent]
    public let kind: ColumnsKind

    public init(content: [RenderBlockContent], kind: ColumnsKind) {
        self.content = content
        self.kind = kind
    }
}

public enum ColumnsKind: String, Codable {
    case columns = "columns"
}

// MARK: - AssessmentsSection
public struct AssessmentsSection: Codable {
    public let anchor: String
    public let assessments: [Assessment]
    public let kind: AssessmentsSectionKind

    public init(anchor: String, assessments: [Assessment], kind: AssessmentsSectionKind) {
        self.anchor = anchor
        self.assessments = assessments
        self.kind = kind
    }
}

// MARK: - Assessment
public struct Assessment: Codable {
    public let choices: [Choice]
    public let content: [RenderBlockContent]?
    public let title: [RenderBlockContent]
    public let type: AssessmentType

    public init(choices: [Choice], content: [RenderBlockContent]?, title: [RenderBlockContent], type: AssessmentType) {
        self.choices = choices
        self.content = content
        self.title = title
        self.type = type
    }
}

// MARK: - Choice
public struct Choice: Codable {
    public let content: [RenderBlockContent]
    public let isCorrect: Bool
    public let justification: [RenderBlockContent]?
    public let reaction: String?

    public init(content: [RenderBlockContent], isCorrect: Bool, justification: [RenderBlockContent]?, reaction: String?) {
        self.content = content
        self.isCorrect = isCorrect
        self.justification = justification
        self.reaction = reaction
    }
}

public enum AssessmentType: String, Codable {
    case multipleChoice = "multiple-choice"
}

public enum AssessmentsSectionKind: String, Codable {
    case assessments = "assessments"
}

// MARK: - VolumeRenderSection
public struct VolumeRenderSection: Codable {
    public let chapters: [Chapter]
    public let content: [RenderBlockContent]?
    public let image: String?
    public let kind: VolumeRenderSectionKind
    public let name: String?

    public init(chapters: [Chapter], content: [RenderBlockContent]?, image: String?, kind: VolumeRenderSectionKind, name: String?) {
        self.chapters = chapters
        self.content = content
        self.image = image
        self.kind = kind
        self.name = name
    }
}

// MARK: - Chapter
public struct Chapter: Codable {
    public let content: [RenderBlockContent]
    public let image: String?
    public let name: String
    public let tutorials: [String]

    public init(content: [RenderBlockContent], image: String?, name: String, tutorials: [String]) {
        self.content = content
        self.image = image
        self.name = name
        self.tutorials = tutorials
    }
}

public enum VolumeRenderSectionKind: String, Codable {
    case volume = "volume"
}

// MARK: - ResourcesRenderSection
public struct ResourcesRenderSection: Codable {
    public let kind: ResourcesRenderSectionKind
    public let tiles: [Tile]

    public init(kind: ResourcesRenderSectionKind, tiles: [Tile]) {
        self.kind = kind
        self.tiles = tiles
    }
}

public enum ResourcesRenderSectionKind: String, Codable {
    case resources = "resources"
}

// MARK: - Tile
public struct Tile: Codable {
    public let action: RenderInlineContent?
    public let content: [RenderBlockContent]
    public let identifier: Identifier
    public let media: String?
    public let title: String

    public init(action: RenderInlineContent?, content: [RenderBlockContent], identifier: Identifier, media: String?, title: String) {
        self.action = action
        self.content = content
        self.identifier = identifier
        self.media = media
        self.title = title
    }
}

public enum Identifier: String, Codable {
    case featured = "featured"
    case documentation = "documentation"
    case sampleCode = "sampleCode"
    case downloads = "downloads"
    case videos = "videos"
    case forums = "forums"
}

// MARK: - Row
public struct Row: Codable {
    public let columns: [Column]
    public let numberOfColumns: Int
    public let type: RowType

    public init(columns: [Column], numberOfColumns: Int, type: RowType) {
        self.columns = columns
        self.numberOfColumns = numberOfColumns
        self.type = type
    }
}

public enum RowType: String, Codable {
    case row = "row"
}

// MARK: - TabNavigator
public struct TabNavigator: Codable {
    public let tabs: [Tab]
    public let type: TabNavigatorType

    public init(tabs: [Tab], type: TabNavigatorType) {
        self.tabs = tabs
        self.type = type
    }
}

public enum TabNavigatorType: String, Codable {
    case tabNavigator = "tabNavigator"
}

// MARK: - OverviewCard
public struct OverviewCard: Codable {
    public let content, head: [RenderBlockContent]
    public let type: OverviewCardType

    public init(content: [RenderBlockContent], head: [RenderBlockContent], type: OverviewCardType) {
        self.content = content
        self.head = head
        self.type = type
    }
}

public enum OverviewCardType: String, Codable {
    case overviewCard = "overviewCard"
}

// MARK: - Links
public struct Links: Codable {
    public let items: [String]
    public let style: LinksStyle
    public let type: LinksType

    public init(items: [String], style: LinksStyle, type: LinksType) {
        self.items = items
        self.style = style
        self.type = type
    }
}

public enum LinksStyle: String, Codable {
    case list = "list"
    case compactGrid = "compactGrid"
    case detailedGrid = "detailedGrid"
}

public enum LinksType: String, Codable {
    case links = "links"
}

// MARK: - Video
public struct Video: Codable {
    public let identifier: String
    public let metadata: RenderContentMetadata?
    public let type: VideoType

    public init(identifier: String, metadata: RenderContentMetadata?, type: VideoType) {
        self.identifier = identifier
        self.metadata = metadata
        self.type = type
    }
}

public enum VideoType: String, Codable {
    case video = "video"
}

// MARK: - ThematicBreak
public struct ThematicBreak: Codable {
    public let type: ThematicBreakType

    public init(type: ThematicBreakType) {
        self.type = type
    }
}

public enum ThematicBreakType: String, Codable {
    case thematicBreak = "thematicBreak"
}

// MARK: - Aside
public struct Aside: Codable {
    public let content: [RenderBlockContent]
    public let name: String?
    public let style: AsideStyle
    public let type: AsideType

    public init(content: [RenderBlockContent], name: String?, style: AsideStyle, type: AsideType) {
        self.content = content
        self.name = name
        self.style = style
        self.type = type
    }
}

public enum AsideStyle: String, Codable {
    case important = "important"
    case note = "note"
    case tip = "tip"
    case warning = "warning"
    case experiment = "experiment"
}

public enum AsideType: String, Codable {
    case aside = "aside"
}

// MARK: - Small
public struct Small: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: SmallType

    public init(inlineContent: [RenderInlineContent], type: SmallType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum SmallType: String, Codable {
    case small = "small"
}

// MARK: - Heading
public struct Heading: Codable {
    public let anchor: String?
    public let level: Int
    public let text: String
    public let type: HeadingType

    public init(anchor: String?, level: Int, text: String, type: HeadingType) {
        self.anchor = anchor
        self.level = level
        self.text = text
        self.type = type
    }
}

public enum HeadingType: String, Codable {
    case heading = "heading"
}

// MARK: - CodeListing
public struct CodeListing: Codable {
    public let code: [String]
    public let copyToClipboard: Bool?
    public let lineAnnotations: [LineAnnotation]?
    public let metadata: RenderContentMetadata?
    public let showLineNumbers: Bool?
    public let syntax: String?
    public let type: CodeListingType
    public let wrap: Int?

    public init(code: [String], copyToClipboard: Bool?, lineAnnotations: [LineAnnotation]?, metadata: RenderContentMetadata?, showLineNumbers: Bool?, syntax: String?, type: CodeListingType, wrap: Int?) {
        self.code = code
        self.copyToClipboard = copyToClipboard
        self.lineAnnotations = lineAnnotations
        self.metadata = metadata
        self.showLineNumbers = showLineNumbers
        self.syntax = syntax
        self.type = type
        self.wrap = wrap
    }
}

public enum CodeListingType: String, Codable {
    case codeListing = "codeListing"
}

// MARK: - Paragraph
public struct Paragraph: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: ParagraphType

    public init(inlineContent: [RenderInlineContent], type: ParagraphType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum ParagraphType: String, Codable {
    case paragraph = "paragraph"
}

// MARK: - OrderedList
public struct OrderedList: Codable {
    public let items: [ListItem]
    public let start: Int?
    public let type: OrderedListType

    public init(items: [ListItem], start: Int?, type: OrderedListType) {
        self.items = items
        self.start = start
        self.type = type
    }
}

// MARK: - ListItem
public struct ListItem: Codable {
    public let checked: Bool?
    public let content: [RenderBlockContent]

    public init(checked: Bool?, content: [RenderBlockContent]) {
        self.checked = checked
        self.content = content
    }
}

public enum OrderedListType: String, Codable {
    case orderedList = "orderedList"
}

// MARK: - UnorderedList
public struct UnorderedList: Codable {
    public let items: [ListItem]
    public let type: UnorderedListType

    public init(items: [ListItem], type: UnorderedListType) {
        self.items = items
        self.type = type
    }
}

public enum UnorderedListType: String, Codable {
    case unorderedList = "unorderedList"
}

// MARK: - TermList
public struct TermList: Codable {
    public let items: [TermListItem]
    public let type: TermListType

    public init(items: [TermListItem], type: TermListType) {
        self.items = items
        self.type = type
    }
}

// MARK: - TermListItem
public struct TermListItem: Codable {
    public let definition: Definition
    public let term: Term

    public init(definition: Definition, term: Term) {
        self.definition = definition
        self.term = term
    }
}

public enum TermListType: String, Codable {
    case termList = "termList"
}

// MARK: - Table
public struct Table: Codable {
    public let alignments: [Alignment]?
    /// Additional data that can be applied per-cell. Property keys have the pattern 'X_Y', where
    /// X is the numerical row index and Y is the numerical column index, both starting from zero.
    public let extendedData: [String: TableExtendedData]?
    public let header: Header
    public let metadata: RenderContentMetadata?
    public let rows: [[[RenderBlockContent]]]
    public let type: TableType

    public init(alignments: [Alignment]?, extendedData: [String: TableExtendedData]?, header: Header, metadata: RenderContentMetadata?, rows: [[[RenderBlockContent]]], type: TableType) {
        self.alignments = alignments
        self.extendedData = extendedData
        self.header = header
        self.metadata = metadata
        self.rows = rows
        self.type = type
    }
}

public enum TableType: String, Codable {
    case table = "table"
}

// MARK: - Step
public struct Step: Codable {
    public let caption: [RenderBlockContent]
    public let code: String?
    public let content: [RenderBlockContent]
    public let media, runtimePreview: String?
    public let type: StepType

    public init(caption: [RenderBlockContent], code: String?, content: [RenderBlockContent], media: String?, runtimePreview: String?, type: StepType) {
        self.caption = caption
        self.code = code
        self.content = content
        self.media = media
        self.runtimePreview = runtimePreview
        self.type = type
    }
}

public enum StepType: String, Codable {
    case step = "step"
}

// MARK: - EndpointExample
public struct EndpointExample: Codable {
    public let request, response: CodeExample
    public let summary: [RenderBlockContent]?
    public let type: EndpointExampleType

    public init(request: CodeExample, response: CodeExample, summary: [RenderBlockContent]?, type: EndpointExampleType) {
        self.request = request
        self.response = response
        self.summary = summary
        self.type = type
    }
}

public enum EndpointExampleType: String, Codable {
    case endpointExample = "endpointExample"
}

// MARK: - DictionaryExample
public struct DictionaryExample: Codable {
    public let example: CodeExample
    public let summary: [RenderBlockContent]?
    public let type: DictionaryExampleType

    public init(example: CodeExample, summary: [RenderBlockContent]?, type: DictionaryExampleType) {
        self.example = example
        self.summary = summary
        self.type = type
    }
}

public enum DictionaryExampleType: String, Codable {
    case dictionaryExample = "dictionaryExample"
}

// MARK: - Text
public struct Text: Codable {
    public let text: String
    public let type: TextType

    public init(text: String, type: TextType) {
        self.text = text
        self.type = type
    }
}

public enum TextType: String, Codable {
    case text = "text"
}

// MARK: - Emphasis
public struct Emphasis: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: EmphasisType

    public init(inlineContent: [RenderInlineContent], type: EmphasisType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum EmphasisType: String, Codable {
    case emphasis = "emphasis"
    case italic = "italic"
}

// MARK: - Strong
public struct Strong: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: StrongType

    public init(inlineContent: [RenderInlineContent], type: StrongType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum StrongType: String, Codable {
    case strong = "strong"
}

// MARK: - CodeVoice
public struct CodeVoice: Codable {
    public let code: String
    public let type: CodeVoiceType

    public init(code: String, type: CodeVoiceType) {
        self.code = code
        self.type = type
    }
}

public enum CodeVoiceType: String, Codable {
    case codeVoice = "codeVoice"
}

// MARK: - Image
public struct Image: Codable {
    public let identifier: String
    public let metadata: RenderContentMetadata?
    public let type: ImageType

    public init(identifier: String, metadata: RenderContentMetadata?, type: ImageType) {
        self.identifier = identifier
        self.metadata = metadata
        self.type = type
    }
}

public enum ImageType: String, Codable {
    case image = "image"
}

// MARK: - InlineHead
public struct InlineHead: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: InlineHeadType

    public init(inlineContent: [RenderInlineContent], type: InlineHeadType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum InlineHeadType: String, Codable {
    case inlineHead = "inlineHead"
}

// MARK: - NewTerm
public struct NewTerm: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: NewTermType

    public init(inlineContent: [RenderInlineContent], type: NewTermType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum NewTermType: String, Codable {
    case newTerm = "newTerm"
}

// MARK: - Superscript
public struct Superscript: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: SuperscriptType

    public init(inlineContent: [RenderInlineContent], type: SuperscriptType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum SuperscriptType: String, Codable {
    case superscript = "superscript"
}

// MARK: - Subscript
public struct Subscript: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: SubscriptType

    public init(inlineContent: [RenderInlineContent], type: SubscriptType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum SubscriptType: String, Codable {
    case typeSubscript = "subscript"
}

// MARK: - Strikethrough
public struct Strikethrough: Codable {
    public let inlineContent: [RenderInlineContent]
    public let type: StrikethroughType

    public init(inlineContent: [RenderInlineContent], type: StrikethroughType) {
        self.inlineContent = inlineContent
        self.type = type
    }
}

public enum StrikethroughType: String, Codable {
    case strikethrough = "strikethrough"
}

// MARK: - Link
public struct Link: Codable {
    public let destination, title: String
    public let type: LinkType

    public init(destination: String, title: String, type: LinkType) {
        self.destination = destination
        self.title = title
        self.type = type
    }
}

public enum LinkType: String, Codable {
    case link = "link"
}

// MARK: - LinkRenderReference
public struct LinkRenderReference: Codable {
    public let identifier: String
    public let title: String?
    public let titleInlineContent: [RenderInlineContent]?
    public let type: LinkType
    public let url: String

    public init(identifier: String, title: String?, titleInlineContent: [RenderInlineContent]?, type: LinkType, url: String) {
        self.identifier = identifier
        self.title = title
        self.titleInlineContent = titleInlineContent
        self.type = type
        self.url = url
    }
}

// MARK: - ImageRenderReference
public struct ImageRenderReference: Codable {
    public let alt: String?
    public let identifier: String
    public let type: ImageType
    public let variants: [RenderReferenceVariant]

    public init(alt: String?, identifier: String, type: ImageType, variants: [RenderReferenceVariant]) {
        self.alt = alt
        self.identifier = identifier
        self.type = type
        self.variants = variants
    }
}

// MARK: - RenderReferenceVariant
public struct RenderReferenceVariant: Codable {
    public let size: Size?
    /// The ID attribute for the image that should be rendered in the SVG file represented by
    /// this variant.
    public let svgID: String?
    public let traits: [RenderReferenceVariantTrait]
    public let url: String

    public init(size: Size?, svgID: String?, traits: [RenderReferenceVariantTrait], url: String) {
        self.size = size
        self.svgID = svgID
        self.traits = traits
        self.url = url
    }
}

// MARK: - Size
public struct Size: Codable {
    public let height, width: Int

    public init(height: Int, width: Int) {
        self.height = height
        self.width = width
    }
}

public enum RenderReferenceVariantTrait: String, Codable {
    case the1X = "1x"
    case the2X = "2x"
    case the3X = "3x"
    case light = "light"
    case dark = "dark"
}

// MARK: - VideoRenderReference
public struct VideoRenderReference: Codable {
    public let alt: String?
    public let identifier: String
    public let poster: String?
    public let type: VideoType
    public let variants: [RenderReferenceVariant]

    public init(alt: String?, identifier: String, poster: String?, type: VideoType, variants: [RenderReferenceVariant]) {
        self.alt = alt
        self.identifier = identifier
        self.poster = poster
        self.type = type
        self.variants = variants
    }
}

// MARK: - FileRenderReference
public struct FileRenderReference: Codable {
    public let content: [String]
    public let fileName, fileType: String
    public let highlights: [FileRenderReferenceHighlight]?
    public let identifier, syntax: String
    public let type: FileRenderReferenceType

    public init(content: [String], fileName: String, fileType: String, highlights: [FileRenderReferenceHighlight]?, identifier: String, syntax: String, type: FileRenderReferenceType) {
        self.content = content
        self.fileName = fileName
        self.fileType = fileType
        self.highlights = highlights
        self.identifier = identifier
        self.syntax = syntax
        self.type = type
    }
}

// MARK: - FileRenderReferenceHighlight
public struct FileRenderReferenceHighlight: Codable {
    public let length: Int?
    public let line: Int
    public let start: Int?

    public init(length: Int?, line: Int, start: Int?) {
        self.length = length
        self.line = line
        self.start = start
    }
}

public enum FileRenderReferenceType: String, Codable {
    case file = "file"
}

// MARK: - FileTypeRenderReference
public struct FileTypeRenderReference: Codable {
    public let displayName, iconBase64, identifier: String
    public let type: FileTypeRenderReferenceType

    public init(displayName: String, iconBase64: String, identifier: String, type: FileTypeRenderReferenceType) {
        self.displayName = displayName
        self.iconBase64 = iconBase64
        self.identifier = identifier
        self.type = type
    }
}

public enum FileTypeRenderReferenceType: String, Codable {
    case fileType = "fileType"
}

// MARK: - XcodeRequirementRenderReference
public struct XcodeRequirementRenderReference: Codable {
    public let identifier, title: String
    public let type: XcodeRequirementRenderReferenceType
    public let url: String

    public init(identifier: String, title: String, type: XcodeRequirementRenderReferenceType, url: String) {
        self.identifier = identifier
        self.title = title
        self.type = type
        self.url = url
    }
}

public enum XcodeRequirementRenderReferenceType: String, Codable {
    case xcodeRequirement = "xcodeRequirement"
}

// MARK: - TopicRenderReference
public struct TopicRenderReference: Codable {
    public let abstract: [RenderInlineContent]?
    public let beta: Bool?
    public let conformance: ConformanceSection?
    public let defaultImplementations: Double?
    public let deprecated: Bool?
    public let estimatedTime: String?
    public let fragments: [DeclarationToken]?
    public let identifier: String
    public let ideTitle: String?
    public let images: [TopicImage]?
    public let kind: RenderReferenceKind
    public let name: String?
    public let navigatorTitle: [DeclarationToken]?
    public let topicRenderReferenceRequired: Bool?
    public let role: DocumentationRole?
    public let tags: [SymbolTag]?
    public let title: String
    public let titleStyle: TitleStyle?
    public let type: TopicRenderReferenceType
    public let url: String

    public enum CodingKeys: String, CodingKey {
        case abstract, beta, conformance, defaultImplementations, deprecated, estimatedTime, fragments, identifier, ideTitle, images, kind, name, navigatorTitle
        case topicRenderReferenceRequired = "required"
        case role, tags, title, titleStyle, type, url
    }

    public init(abstract: [RenderInlineContent]?, beta: Bool?, conformance: ConformanceSection?, defaultImplementations: Double?, deprecated: Bool?, estimatedTime: String?, fragments: [DeclarationToken]?, identifier: String, ideTitle: String?, images: [TopicImage]?, kind: RenderReferenceKind, name: String?, navigatorTitle: [DeclarationToken]?, topicRenderReferenceRequired: Bool?, role: DocumentationRole?, tags: [SymbolTag]?, title: String, titleStyle: TitleStyle?, type: TopicRenderReferenceType, url: String) {
        self.abstract = abstract
        self.beta = beta
        self.conformance = conformance
        self.defaultImplementations = defaultImplementations
        self.deprecated = deprecated
        self.estimatedTime = estimatedTime
        self.fragments = fragments
        self.identifier = identifier
        self.ideTitle = ideTitle
        self.images = images
        self.kind = kind
        self.name = name
        self.navigatorTitle = navigatorTitle
        self.topicRenderReferenceRequired = topicRenderReferenceRequired
        self.role = role
        self.tags = tags
        self.title = title
        self.titleStyle = titleStyle
        self.type = type
        self.url = url
    }
}

// MARK: - ConformanceSection
public struct ConformanceSection: Codable {
    public let availabilityPrefix, conformancePrefix, constraints: [RenderInlineContent]

    public init(availabilityPrefix: [RenderInlineContent], conformancePrefix: [RenderInlineContent], constraints: [RenderInlineContent]) {
        self.availabilityPrefix = availabilityPrefix
        self.conformancePrefix = conformancePrefix
        self.constraints = constraints
    }
}

// MARK: - DeclarationToken
public struct DeclarationToken: Codable {
    public let highlight: Highlight?
    public let identifier: String?
    public let kind: DeclarationTokenKind
    public let preciseIdentifier: String?
    public let text: String

    public init(highlight: Highlight?, identifier: String?, kind: DeclarationTokenKind, preciseIdentifier: String?, text: String) {
        self.highlight = highlight
        self.identifier = identifier
        self.kind = kind
        self.preciseIdentifier = preciseIdentifier
        self.text = text
    }
}

public enum Highlight: String, Codable {
    case changed = "changed"
}

public enum DeclarationTokenKind: String, Codable {
    case keyword = "keyword"
    case attribute = "attribute"
    case number = "number"
    case string = "string"
    case identifier = "identifier"
    case typeIdentifier = "typeIdentifier"
    case genericParameter = "genericParameter"
    case text = "text"
    case internalParam = "internalParam"
    case externalParam = "externalParam"
    case label = "label"
}

// MARK: - TopicImage
public struct TopicImage: Codable {
    public let identifier: String
    public let type: TopicImageType

    public init(identifier: String, type: TopicImageType) {
        self.identifier = identifier
        self.type = type
    }
}

public enum TopicImageType: String, Codable {
    case icon = "icon"
    case card = "card"
}

public enum RenderReferenceKind: String, Codable {
    case article = "article"
    case project = "project"
    case section = "section"
    case overview = "overview"
    case symbol = "symbol"
    case root = "root"
    case technologies = "technologies"
}

public enum DocumentationRole: String, Codable {
    case symbol = "symbol"
    case containerSymbol = "containerSymbol"
    case restRequestSymbol = "restRequestSymbol"
    case dictionarySymbol = "dictionarySymbol"
    case pseudoSymbol = "pseudoSymbol"
    case pseudoCollection = "pseudoCollection"
    case collection = "collection"
    case collectionGroup = "collectionGroup"
    case article = "article"
    case sampleCode = "sampleCode"
    case overview = "overview"
    case table = "table"
    case codeListing = "codeListing"
    case link = "link"
    case project = "project"
    case subsection = "subsection"
    case task = "task"
    case restExample = "restExample"
}

// MARK: - SymbolTag
public struct SymbolTag: Codable {
    public let text, type: String

    public init(text: String, type: String) {
        self.text = text
        self.type = type
    }
}

public enum TitleStyle: String, Codable {
    case title = "title"
    case symbol = "symbol"
}

public enum TopicRenderReferenceType: String, Codable {
    case topic = "topic"
    case section = "section"
}

// MARK: - DownloadRenderReference
public struct DownloadRenderReference: Codable {
    public let checksum: String?
    public let identifier: String
    public let type: DownloadRenderReferenceType
    public let url: String

    public init(checksum: String?, identifier: String, type: DownloadRenderReferenceType, url: String) {
        self.checksum = checksum
        self.identifier = identifier
        self.type = type
        self.url = url
    }
}

public enum DownloadRenderReferenceType: String, Codable {
    case download = "download"
    case externalLocation = "externalLocation"
}

// MARK: - UnresolvableRenderReference
public struct UnresolvableRenderReference: Codable {
    public let identifier, title: String
    public let type: UnresolvableRenderReferenceType

    public init(identifier: String, title: String, type: UnresolvableRenderReferenceType) {
        self.identifier = identifier
        self.title = title
        self.type = type
    }
}

public enum UnresolvableRenderReferenceType: String, Codable {
    case unresolvable = "unresolvable"
}

// MARK: - DocumentationRenderNode
public struct DocumentationRenderNode: Codable {
    public let abstract: [RenderInlineContent]?
    public let defaultImplementationsSections: [TasksGroupSection]?
    public let deprecationSummary: [RenderBlockContent]?
    public let diffAvailability: DiffAvailability?
    public let documentVersion: Int?
    public let downloadNotAvailableSummary: [RenderBlockContent]?
    public let hierarchy: DocumentationHierarchy?
    public let identifier: ResolvedTopicReference
    public let kind: DocumentationRenderNodeKind
    public let metadata: DocumentationMetadata
    public let primaryContentSections: [DocumentationPrimaryRenderSection]?
    public let references: [String: RenderReference]?
    public let relationshipsSections: [RelationshipsGroupSection]?
    public let sampleCodeDownload: SampleDownload?
    public let schemaVersion: SchemaVersion
    public let sections: [RenderSection]
    public let seeAlsoSections, topicSections: [TasksGroupSection]?
    public let topicSectionsStyle: TopicSectionsStyle?
    public let variantOverrides: [VariantOverride]?
    public let variants: [RenderNodeVariant]?

    public init(abstract: [RenderInlineContent]?, defaultImplementationsSections: [TasksGroupSection]?, deprecationSummary: [RenderBlockContent]?, diffAvailability: DiffAvailability?, documentVersion: Int?, downloadNotAvailableSummary: [RenderBlockContent]?, hierarchy: DocumentationHierarchy?, identifier: ResolvedTopicReference, kind: DocumentationRenderNodeKind, metadata: DocumentationMetadata, primaryContentSections: [DocumentationPrimaryRenderSection]?, references: [String: RenderReference]?, relationshipsSections: [RelationshipsGroupSection]?, sampleCodeDownload: SampleDownload?, schemaVersion: SchemaVersion, sections: [RenderSection], seeAlsoSections: [TasksGroupSection]?, topicSections: [TasksGroupSection]?, topicSectionsStyle: TopicSectionsStyle?, variantOverrides: [VariantOverride]?, variants: [RenderNodeVariant]?) {
        self.abstract = abstract
        self.defaultImplementationsSections = defaultImplementationsSections
        self.deprecationSummary = deprecationSummary
        self.diffAvailability = diffAvailability
        self.documentVersion = documentVersion
        self.downloadNotAvailableSummary = downloadNotAvailableSummary
        self.hierarchy = hierarchy
        self.identifier = identifier
        self.kind = kind
        self.metadata = metadata
        self.primaryContentSections = primaryContentSections
        self.references = references
        self.relationshipsSections = relationshipsSections
        self.sampleCodeDownload = sampleCodeDownload
        self.schemaVersion = schemaVersion
        self.sections = sections
        self.seeAlsoSections = seeAlsoSections
        self.topicSections = topicSections
        self.topicSectionsStyle = topicSectionsStyle
        self.variantOverrides = variantOverrides
        self.variants = variants
    }
}

// MARK: - TasksGroupSection
public struct TasksGroupSection: Codable {
    public let abstract: [RenderInlineContent]?
    public let anchor: String?
    public let discussion: ContentRenderSection?
    public let generated: Bool?
    public let identifiers: [String]
    public let title: String?

    public init(abstract: [RenderInlineContent]?, anchor: String?, discussion: ContentRenderSection?, generated: Bool?, identifiers: [String], title: String?) {
        self.abstract = abstract
        self.anchor = anchor
        self.discussion = discussion
        self.generated = generated
        self.identifiers = identifiers
        self.title = title
    }
}

// MARK: - ContentRenderSection
public struct ContentRenderSection: Codable {
    public let content: [RenderBlockContent]
    public let kind: ContentRenderSectionKind

    public init(content: [RenderBlockContent], kind: ContentRenderSectionKind) {
        self.content = content
        self.kind = kind
    }
}

public enum ContentRenderSectionKind: String, Codable {
    case content = "content"
}

// MARK: - DiffAvailability
public struct DiffAvailability: Codable {
    public let beta, major, minor, sdk: DiffAvailabilityInfo?

    public init(beta: DiffAvailabilityInfo?, major: DiffAvailabilityInfo?, minor: DiffAvailabilityInfo?, sdk: DiffAvailabilityInfo?) {
        self.beta = beta
        self.major = major
        self.minor = minor
        self.sdk = sdk
    }
}

// MARK: - DiffAvailabilityInfo
public struct DiffAvailabilityInfo: Codable {
    public let change: Change
    public let platform: String
    public let versions: [String]

    public init(change: Change, platform: String, versions: [String]) {
        self.change = change
        self.platform = platform
        self.versions = versions
    }
}

public enum Change: String, Codable {
    case added = "added"
    case modified = "modified"
    case deprecated = "deprecated"
}

// MARK: - DocumentationHierarchy
public struct DocumentationHierarchy: Codable {
    public let paths: [[String]]

    public init(paths: [[String]]) {
        self.paths = paths
    }
}

// MARK: - ResolvedTopicReference
public struct ResolvedTopicReference: Codable {
    public let interfaceLanguage, url: String

    public init(interfaceLanguage: String, url: String) {
        self.interfaceLanguage = interfaceLanguage
        self.url = url
    }
}

public enum DocumentationRenderNodeKind: String, Codable {
    case symbol = "symbol"
    case article = "article"
}

// MARK: - DocumentationMetadata
public struct DocumentationMetadata: Codable {
    public let availableLanguages: [String]?
    public let category, categoryPathComponent: String?
    public let color: TopicColor?
    public let conformance: ConformanceSection?
    /// A dictionary containing arbitrary, user-provided metadata key/value pairs.
    ///
    /// These values are authored using the `@CustomMetadata(key:value:)` directive.
    public let customMetadata: [String: String]?
    public let extendedModule, externalID: String?
    public let fragments: [DeclarationToken]?
    public let images: [TopicImage]?
    public let modules: [DocumentationMetadataModule]?
    public let navigatorTitle: [DeclarationToken]?
    public let parent: Parent?
    public let platforms: [PlatformAvailability]?
    public let remoteSource: RemoteSource?
    public let documentationMetadataRequired: Bool?
    public let role: DocumentationRole?
    public let roleHeading, sourceFileURI, symbolKind: String?
    public let tags: [SymbolTag]?
    public let title: String

    public enum CodingKeys: String, CodingKey {
        case availableLanguages, category, categoryPathComponent, color, conformance, customMetadata, extendedModule, externalID, fragments, images, modules, navigatorTitle, parent, platforms, remoteSource
        case documentationMetadataRequired = "required"
        case role, roleHeading, sourceFileURI, symbolKind, tags, title
    }

    public init(availableLanguages: [String]?, category: String?, categoryPathComponent: String?, color: TopicColor?, conformance: ConformanceSection?, customMetadata: [String: String]?, extendedModule: String?, externalID: String?, fragments: [DeclarationToken]?, images: [TopicImage]?, modules: [DocumentationMetadataModule]?, navigatorTitle: [DeclarationToken]?, parent: Parent?, platforms: [PlatformAvailability]?, remoteSource: RemoteSource?, documentationMetadataRequired: Bool?, role: DocumentationRole?, roleHeading: String?, sourceFileURI: String?, symbolKind: String?, tags: [SymbolTag]?, title: String) {
        self.availableLanguages = availableLanguages
        self.category = category
        self.categoryPathComponent = categoryPathComponent
        self.color = color
        self.conformance = conformance
        self.customMetadata = customMetadata
        self.extendedModule = extendedModule
        self.externalID = externalID
        self.fragments = fragments
        self.images = images
        self.modules = modules
        self.navigatorTitle = navigatorTitle
        self.parent = parent
        self.platforms = platforms
        self.remoteSource = remoteSource
        self.documentationMetadataRequired = documentationMetadataRequired
        self.role = role
        self.roleHeading = roleHeading
        self.sourceFileURI = sourceFileURI
        self.symbolKind = symbolKind
        self.tags = tags
        self.title = title
    }
}

// MARK: - TopicColor
public struct TopicColor: Codable {
    public let standardColorIdentifier: StandardColorIdentifier?

    public init(standardColorIdentifier: StandardColorIdentifier?) {
        self.standardColorIdentifier = standardColorIdentifier
    }
}

public enum StandardColorIdentifier: String, Codable {
    case blue = "blue"
    case gray = "gray"
    case green = "green"
    case orange = "orange"
    case purple = "purple"
    case red = "red"
    case yellow = "yellow"
}

// MARK: - DocumentationMetadataModule
public struct DocumentationMetadataModule: Codable {
    public let name: String
    public let relatedModules: [String]?

    public init(name: String, relatedModules: [String]?) {
        self.name = name
        self.relatedModules = relatedModules
    }
}

// MARK: - Parent
public struct Parent: Codable {
    public let title: String

    public init(title: String) {
        self.title = title
    }
}

// MARK: - PlatformAvailability
public struct PlatformAvailability: Codable {
    public let beta: Bool?
    public let current: String?
    public let deprecated: Bool?
    public let deprecatedAt, introducedAt, message, name: String?
    public let obsoletedAt, renamed: String?
    public let unavailable, unconditionallyDeprecated, unconditionallyUnavailable: Bool?

    public init(beta: Bool?, current: String?, deprecated: Bool?, deprecatedAt: String?, introducedAt: String?, message: String?, name: String?, obsoletedAt: String?, renamed: String?, unavailable: Bool?, unconditionallyDeprecated: Bool?, unconditionallyUnavailable: Bool?) {
        self.beta = beta
        self.current = current
        self.deprecated = deprecated
        self.deprecatedAt = deprecatedAt
        self.introducedAt = introducedAt
        self.message = message
        self.name = name
        self.obsoletedAt = obsoletedAt
        self.renamed = renamed
        self.unavailable = unavailable
        self.unconditionallyDeprecated = unconditionallyDeprecated
        self.unconditionallyUnavailable = unconditionallyUnavailable
    }
}

// MARK: - RemoteSource
public struct RemoteSource: Codable {
    public let fileName, url: String

    public init(fileName: String, url: String) {
        self.fileName = fileName
        self.url = url
    }
}

public enum DocumentationPrimaryRenderSection: Codable {
    case attributes(AttributesSection)
    case content(ContentRenderSection)
    case declarations(DeclarationsRenderSection)
    case details(DetailsRenderSection)
    case mentions(MentionsRenderSection)
    case parameters(ParametersRenderSection)
    case possibleValues(PossibleValuesSection)
    case properties(PropertiesSection)
    case restBody(RESTBodyRenderSection)
    case restEndpoint(RESTEndpointRenderSection)
    case restParameters(RESTParametersRenderSection)
    case restResponses(RESTResponsesRenderSection)

    private enum CodingKeys: String, CodingKey {
        case discriminator = "kind"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        switch try container.decode(String.self, forKey: .discriminator) {
        case "mentions":
            self = .mentions(try MentionsRenderSection(from: decoder))
        case "declarations":
            self = .declarations(try DeclarationsRenderSection(from: decoder))
        case "parameters":
            self = .parameters(try ParametersRenderSection(from: decoder))
        case "content":
            self = .content(try ContentRenderSection(from: decoder))
        case "restParameters":
            self = .restParameters(try RESTParametersRenderSection(from: decoder))
        case "restResponses":
            self = .restResponses(try RESTResponsesRenderSection(from: decoder))
        case "restBody":
            self = .restBody(try RESTBodyRenderSection(from: decoder))
        case "restEndpoint":
            self = .restEndpoint(try RESTEndpointRenderSection(from: decoder))
        case "details":
            self = .details(try DetailsRenderSection(from: decoder))
        case "possibleValues":
            self = .possibleValues(try PossibleValuesSection(from: decoder))
        case "attributes":
            self = .attributes(try AttributesSection(from: decoder))
        case "properties":
            self = .properties(try PropertiesSection(from: decoder))
        default:
            throw DecodingError.typeMismatch(DocumentationPrimaryRenderSection.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for DocumentationPrimaryRenderSection"))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .attributes(let x):
            try container.encode(x)
        case .content(let x):
            try container.encode(x)
        case .declarations(let x):
            try container.encode(x)
        case .details(let x):
            try container.encode(x)
        case .mentions(let x):
            try container.encode(x)
        case .parameters(let x):
            try container.encode(x)
        case .possibleValues(let x):
            try container.encode(x)
        case .properties(let x):
            try container.encode(x)
        case .restBody(let x):
            try container.encode(x)
        case .restEndpoint(let x):
            try container.encode(x)
        case .restParameters(let x):
            try container.encode(x)
        case .restResponses(let x):
            try container.encode(x)
        }
    }
}

// MARK: - MentionsRenderSection
public struct MentionsRenderSection: Codable {
    public let kind: MentionsRenderSectionKind
    public let mentions: [String]

    public init(kind: MentionsRenderSectionKind, mentions: [String]) {
        self.kind = kind
        self.mentions = mentions
    }
}

public enum MentionsRenderSectionKind: String, Codable {
    case mentions = "mentions"
}

// MARK: - DeclarationsRenderSection
public struct DeclarationsRenderSection: Codable {
    public let declarations: [Declaration]
    public let kind: DeclarationsRenderSectionKind
    public let title: String?

    public init(declarations: [Declaration], kind: DeclarationsRenderSectionKind, title: String?) {
        self.declarations = declarations
        self.kind = kind
        self.title = title
    }
}

// MARK: - Declaration
public struct Declaration: Codable {
    public let languages: [String]?
    public let otherDeclarations: OtherDeclarations?
    public let platforms: [String?]
    public let tokens: [DeclarationToken]

    public init(languages: [String]?, otherDeclarations: OtherDeclarations?, platforms: [String?], tokens: [DeclarationToken]) {
        self.languages = languages
        self.otherDeclarations = otherDeclarations
        self.platforms = platforms
        self.tokens = tokens
    }
}

// MARK: - OtherDeclarations
public struct OtherDeclarations: Codable {
    public let declarations: [OtherDeclaration]
    public let displayIndex: Int

    public init(declarations: [OtherDeclaration], displayIndex: Int) {
        self.declarations = declarations
        self.displayIndex = displayIndex
    }
}

// MARK: - OtherDeclaration
public struct OtherDeclaration: Codable {
    public let conformance: ConformanceSection?
    public let identifier: String
    public let tokens: [DeclarationToken]

    public init(conformance: ConformanceSection?, identifier: String, tokens: [DeclarationToken]) {
        self.conformance = conformance
        self.identifier = identifier
        self.tokens = tokens
    }
}

public enum DeclarationsRenderSectionKind: String, Codable {
    case declarations = "declarations"
}

// MARK: - ParametersRenderSection
public struct ParametersRenderSection: Codable {
    public let kind: ParametersRenderSectionKind
    public let parameters: [DocumentationParameter]
    public let title: String?

    public init(kind: ParametersRenderSectionKind, parameters: [DocumentationParameter], title: String?) {
        self.kind = kind
        self.parameters = parameters
        self.title = title
    }
}

public enum ParametersRenderSectionKind: String, Codable {
    case parameters = "parameters"
}

// MARK: - DocumentationParameter
public struct DocumentationParameter: Codable {
    public let content: [RenderBlockContent]
    public let name: String

    public init(content: [RenderBlockContent], name: String) {
        self.content = content
        self.name = name
    }
}

// MARK: - RESTParametersRenderSection
public struct RESTParametersRenderSection: Codable {
    public let items: [TypedProperty]
    public let kind: RESTParametersRenderSectionKind
    public let source: Source
    public let title: String

    public init(items: [TypedProperty], kind: RESTParametersRenderSectionKind, source: Source, title: String) {
        self.items = items
        self.kind = kind
        self.source = source
        self.title = title
    }
}

// MARK: - TypedProperty
public struct TypedProperty: Codable {
    public let attributes: [Attribute]?
    public let content: [RenderBlockContent]?
    public let deprecated: Bool?
    public let introducedVersion, mimeType: String?
    public let name: String
    public let readOnly, typedPropertyRequired: Bool?
    public let type: [DeclarationToken]
    public let typeDetails: [TypeDetails]?

    public enum CodingKeys: String, CodingKey {
        case attributes, content, deprecated, introducedVersion, mimeType, name, readOnly
        case typedPropertyRequired = "required"
        case type, typeDetails
    }

    public init(attributes: [Attribute]?, content: [RenderBlockContent]?, deprecated: Bool?, introducedVersion: String?, mimeType: String?, name: String, readOnly: Bool?, typedPropertyRequired: Bool?, type: [DeclarationToken], typeDetails: [TypeDetails]?) {
        self.attributes = attributes
        self.content = content
        self.deprecated = deprecated
        self.introducedVersion = introducedVersion
        self.mimeType = mimeType
        self.name = name
        self.readOnly = readOnly
        self.typedPropertyRequired = typedPropertyRequired
        self.type = type
        self.typeDetails = typeDetails
    }
}

// MARK: - Attribute
public struct Attribute: Codable {
    public let kind: AttributeKind
    public let title, value: String?
    public let values: [ValueUnion]?

    public init(kind: AttributeKind, title: String?, value: String?, values: [ValueUnion]?) {
        self.kind = kind
        self.title = title
        self.value = value
        self.values = values
    }
}

public enum AttributeKind: String, Codable {
    case kindDefault = "default"
    case minimum = "minimum"
    case minimumExclusive = "minimumExclusive"
    case maximum = "maximum"
    case maximumExclusive = "maximumExclusive"
    case minimumLength = "minimumLength"
    case maximumLength = "maximumLength"
    case allowedValues = "allowedValues"
    case allowedTypes = "allowedTypes"
}

public enum ValueUnion: Codable {
    case declarationTokenArray([DeclarationToken])
    case string(String)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode([DeclarationToken].self) {
            self = .declarationTokenArray(x)
            return
        }
        if let x = try? container.decode(String.self) {
            self = .string(x)
            return
        }
        throw DecodingError.typeMismatch(ValueUnion.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ValueUnion"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .declarationTokenArray(let x):
            try container.encode(x)
        case .string(let x):
            try container.encode(x)
        }
    }
}

// MARK: - TypeDetails
public struct TypeDetails: Codable {
    public let arrayMode: Bool?
    public let baseType: String?

    public init(arrayMode: Bool?, baseType: String?) {
        self.arrayMode = arrayMode
        self.baseType = baseType
    }
}

public enum RESTParametersRenderSectionKind: String, Codable {
    case restParameters = "restParameters"
}

public enum Source: String, Codable {
    case query = "query"
    case path = "path"
    case header = "header"
}

// MARK: - RESTResponsesRenderSection
public struct RESTResponsesRenderSection: Codable {
    public let items: [RESTResponse]
    public let kind: RESTResponsesRenderSectionKind
    public let title: String

    public init(items: [RESTResponse], kind: RESTResponsesRenderSectionKind, title: String) {
        self.items = items
        self.kind = kind
        self.title = title
    }
}

// MARK: - RESTResponse
public struct RESTResponse: Codable {
    public let content: [RenderBlockContent]?
    public let mimeType, reason: String?
    public let status: Double
    public let type: [DeclarationToken]

    public init(content: [RenderBlockContent]?, mimeType: String?, reason: String?, status: Double, type: [DeclarationToken]) {
        self.content = content
        self.mimeType = mimeType
        self.reason = reason
        self.status = status
        self.type = type
    }
}

public enum RESTResponsesRenderSectionKind: String, Codable {
    case restResponses = "restResponses"
}

// MARK: - RESTBodyRenderSection
public struct RESTBodyRenderSection: Codable {
    public let bodyContentType: [DeclarationToken]
    public let content: [RenderBlockContent]?
    public let kind: RESTBodyRenderSectionKind
    public let mimeType: String
    public let parameters: [TypedProperty]?
    public let title: String

    public init(bodyContentType: [DeclarationToken], content: [RenderBlockContent]?, kind: RESTBodyRenderSectionKind, mimeType: String, parameters: [TypedProperty]?, title: String) {
        self.bodyContentType = bodyContentType
        self.content = content
        self.kind = kind
        self.mimeType = mimeType
        self.parameters = parameters
        self.title = title
    }
}

public enum RESTBodyRenderSectionKind: String, Codable {
    case restBody = "restBody"
}

// MARK: - RESTEndpointRenderSection
public struct RESTEndpointRenderSection: Codable {
    public let kind: RESTEndpointRenderSectionKind
    public let title: String
    public let tokens: [EndpointToken]

    public init(kind: RESTEndpointRenderSectionKind, title: String, tokens: [EndpointToken]) {
        self.kind = kind
        self.title = title
        self.tokens = tokens
    }
}

public enum RESTEndpointRenderSectionKind: String, Codable {
    case restEndpoint = "restEndpoint"
}

// MARK: - EndpointToken
public struct EndpointToken: Codable {
    public let kind: EndpointTokenKind
    public let text: String

    public init(kind: EndpointTokenKind, text: String) {
        self.kind = kind
        self.text = text
    }
}

public enum EndpointTokenKind: String, Codable {
    case method = "method"
    case baseURL = "baseURL"
    case path = "path"
    case parameter = "parameter"
    case text = "text"
}

// MARK: - DetailsRenderSection
public struct DetailsRenderSection: Codable {
    public let details: DetailsSection
    public let kind: DetailsRenderSectionKind
    public let title: String

    public init(details: DetailsSection, kind: DetailsRenderSectionKind, title: String) {
        self.details = details
        self.kind = kind
        self.title = title
    }
}

// MARK: - DetailsSection
public struct DetailsSection: Codable {
    public let ideTitle: String?
    public let name: String
    public let platforms: [String]
    public let rawName: String?
    public let titleStyle: TitleStyle
    public let value: [TypeDetails]

    public init(ideTitle: String?, name: String, platforms: [String], rawName: String?, titleStyle: TitleStyle, value: [TypeDetails]) {
        self.ideTitle = ideTitle
        self.name = name
        self.platforms = platforms
        self.rawName = rawName
        self.titleStyle = titleStyle
        self.value = value
    }
}

public enum DetailsRenderSectionKind: String, Codable {
    case details = "details"
}

// MARK: - PossibleValuesSection
public struct PossibleValuesSection: Codable {
    public let kind: PossibleValuesSectionKind
    public let title: String?
    public let values: [ValueClass]

    public init(kind: PossibleValuesSectionKind, title: String?, values: [ValueClass]) {
        self.kind = kind
        self.title = title
        self.values = values
    }
}

public enum PossibleValuesSectionKind: String, Codable {
    case possibleValues = "possibleValues"
}

// MARK: - ValueClass
public struct ValueClass: Codable {
    public let content: [RenderBlockContent]?
    public let name: String

    public init(content: [RenderBlockContent]?, name: String) {
        self.content = content
        self.name = name
    }
}

// MARK: - AttributesSection
public struct AttributesSection: Codable {
    public let attributes: [Attribute]?
    public let kind: AttributesSectionKind
    public let title: String

    public init(attributes: [Attribute]?, kind: AttributesSectionKind, title: String) {
        self.attributes = attributes
        self.kind = kind
        self.title = title
    }
}

public enum AttributesSectionKind: String, Codable {
    case attributes = "attributes"
}

// MARK: - PropertiesSection
public struct PropertiesSection: Codable {
    public let items: [TypedProperty]?
    public let kind: PropertiesSectionKind
    public let title: String

    public init(items: [TypedProperty]?, kind: PropertiesSectionKind, title: String) {
        self.items = items
        self.kind = kind
        self.title = title
    }
}

public enum PropertiesSectionKind: String, Codable {
    case properties = "properties"
}

// MARK: - RenderReference
public struct RenderReference: Codable {
    public let alt: String?
    public let identifier: String
    public let type: RenderReferenceType
    public let variants: [RenderReferenceVariant]?
    public let poster: String?
    public let content: [String]?
    public let fileName, fileType: String?
    public let highlights: [FileRenderReferenceHighlight]?
    public let syntax, displayName, iconBase64: String?
    public let title: String?
    public let url: String?
    public let abstract: [RenderInlineContent]?
    public let beta: Bool?
    public let conformance: ConformanceSection?
    public let defaultImplementations: Double?
    public let deprecated: Bool?
    public let estimatedTime: String?
    public let fragments: [DeclarationToken]?
    public let ideTitle: String?
    public let images: [TopicImage]?
    public let kind: RenderReferenceKind?
    public let name: String?
    public let navigatorTitle: [DeclarationToken]?
    public let renderReferenceRequired: Bool?
    public let role: DocumentationRole?
    public let tags: [SymbolTag]?
    public let titleStyle: TitleStyle?
    public let checksum: String?
    public let titleInlineContent: [RenderInlineContent]?

    public enum CodingKeys: String, CodingKey {
        case alt, identifier, type, variants, poster, content, fileName, fileType, highlights, syntax, displayName, iconBase64, title, url, abstract, beta, conformance, defaultImplementations, deprecated, estimatedTime, fragments, ideTitle, images, kind, name, navigatorTitle
        case renderReferenceRequired = "required"
        case role, tags, titleStyle, checksum, titleInlineContent
    }

    public init(alt: String?, identifier: String, type: RenderReferenceType, variants: [RenderReferenceVariant]?, poster: String?, content: [String]?, fileName: String?, fileType: String?, highlights: [FileRenderReferenceHighlight]?, syntax: String?, displayName: String?, iconBase64: String?, title: String?, url: String?, abstract: [RenderInlineContent]?, beta: Bool?, conformance: ConformanceSection?, defaultImplementations: Double?, deprecated: Bool?, estimatedTime: String?, fragments: [DeclarationToken]?, ideTitle: String?, images: [TopicImage]?, kind: RenderReferenceKind?, name: String?, navigatorTitle: [DeclarationToken]?, renderReferenceRequired: Bool?, role: DocumentationRole?, tags: [SymbolTag]?, titleStyle: TitleStyle?, checksum: String?, titleInlineContent: [RenderInlineContent]?) {
        self.alt = alt
        self.identifier = identifier
        self.type = type
        self.variants = variants
        self.poster = poster
        self.content = content
        self.fileName = fileName
        self.fileType = fileType
        self.highlights = highlights
        self.syntax = syntax
        self.displayName = displayName
        self.iconBase64 = iconBase64
        self.title = title
        self.url = url
        self.abstract = abstract
        self.beta = beta
        self.conformance = conformance
        self.defaultImplementations = defaultImplementations
        self.deprecated = deprecated
        self.estimatedTime = estimatedTime
        self.fragments = fragments
        self.ideTitle = ideTitle
        self.images = images
        self.kind = kind
        self.name = name
        self.navigatorTitle = navigatorTitle
        self.renderReferenceRequired = renderReferenceRequired
        self.role = role
        self.tags = tags
        self.titleStyle = titleStyle
        self.checksum = checksum
        self.titleInlineContent = titleInlineContent
    }
}

public enum RenderReferenceType: String, Codable {
    case image = "image"
    case video = "video"
    case file = "file"
    case fileType = "fileType"
    case xcodeRequirement = "xcodeRequirement"
    case topic = "topic"
    case section = "section"
    case download = "download"
    case externalLocation = "externalLocation"
    case unresolvable = "unresolvable"
    case link = "link"
}

// MARK: - RelationshipsGroupSection
public struct RelationshipsGroupSection: Codable {
    public let identifiers: [String]
    public let kind: RelationshipsGroupSectionKind
    public let title: String
    public let type: RelationshipsGroupSectionType

    public init(identifiers: [String], kind: RelationshipsGroupSectionKind, title: String, type: RelationshipsGroupSectionType) {
        self.identifiers = identifiers
        self.kind = kind
        self.title = title
        self.type = type
    }
}

public enum RelationshipsGroupSectionKind: String, Codable {
    case relationships = "relationships"
}

public enum RelationshipsGroupSectionType: String, Codable {
    case conformsTo = "conformsTo"
    case conformingTypes = "conformingTypes"
    case inheritsFrom = "inheritsFrom"
    case inheritedBy = "inheritedBy"
}

// MARK: - SampleDownload
public struct SampleDownload: Codable {
    public let action: Reference
    public let kind: SampleDownloadKind

    public init(action: Reference, kind: SampleDownloadKind) {
        self.action = action
        self.kind = kind
    }
}

// MARK: - Reference
public struct Reference: Codable {
    public let identifier: String
    public let isActive: Bool
    public let overridingTitle: String?
    public let overridingTitleInlineContent: [RenderInlineContent]?
    public let type: ReferenceType

    public init(identifier: String, isActive: Bool, overridingTitle: String?, overridingTitleInlineContent: [RenderInlineContent]?, type: ReferenceType) {
        self.identifier = identifier
        self.isActive = isActive
        self.overridingTitle = overridingTitle
        self.overridingTitleInlineContent = overridingTitleInlineContent
        self.type = type
    }
}

public enum ReferenceType: String, Codable {
    case reference = "reference"
}

public enum SampleDownloadKind: String, Codable {
    case sampleDownload = "sampleDownload"
}

// MARK: - SchemaVersion
public struct SchemaVersion: Codable {
    public let major, minor, patch: Int

    public init(major: Int, minor: Int, patch: Int) {
        self.major = major
        self.minor = minor
        self.patch = patch
    }
}

// MARK: - RenderSection
public struct RenderSection: Codable {
    public let backgroundImage: String?
    public let content: [RenderBlockContent]?
    public let estimatedTimeInMinutes: Int?
    public let kind: RenderSectionKind
    public let title: String?
    public let abstract: [RenderInlineContent]?
    public let action: RenderInlineContent?
    public let featuredEyebrow, media: String?
    public let tasks: [Task]?
    public let anchor: String?
    public let assessments: [Assessment]?
    public let chapters: [Chapter]?
    public let image, name: String?
    public let tiles: [Tile]?

    public init(backgroundImage: String?, content: [RenderBlockContent]?, estimatedTimeInMinutes: Int?, kind: RenderSectionKind, title: String?, abstract: [RenderInlineContent]?, action: RenderInlineContent?, featuredEyebrow: String?, media: String?, tasks: [Task]?, anchor: String?, assessments: [Assessment]?, chapters: [Chapter]?, image: String?, name: String?, tiles: [Tile]?) {
        self.backgroundImage = backgroundImage
        self.content = content
        self.estimatedTimeInMinutes = estimatedTimeInMinutes
        self.kind = kind
        self.title = title
        self.abstract = abstract
        self.action = action
        self.featuredEyebrow = featuredEyebrow
        self.media = media
        self.tasks = tasks
        self.anchor = anchor
        self.assessments = assessments
        self.chapters = chapters
        self.image = image
        self.name = name
        self.tiles = tiles
    }
}

public enum RenderSectionKind: String, Codable {
    case hero = "hero"
    case intro = "intro"
    case articleBody = "articleBody"
    case callToAction = "callToAction"
    case tasks = "tasks"
    case assessments = "assessments"
    case volume = "volume"
    case resources = "resources"
}

public enum TopicSectionsStyle: String, Codable {
    case list = "list"
    case compactGrid = "compactGrid"
    case detailedGrid = "detailedGrid"
    case hidden = "hidden"
}

// MARK: - VariantOverride
public struct VariantOverride: Codable {
    public let patch: [JSONPatchElement]
    public let traits: [TraitInterfaceLanguage]

    public init(patch: [JSONPatchElement], traits: [TraitInterfaceLanguage]) {
        self.patch = patch
        self.traits = traits
    }
}

// MARK: - JSONPatchElement
public struct JSONPatchElement: Codable {
    public let op: Op
    public let path: String
    public let value: JSONAny?
    public let from: String?

    public init(op: Op, path: String, value: JSONAny?, from: String?) {
        self.op = op
        self.path = path
        self.value = value
        self.from = from
    }
}

public enum Op: String, Codable {
    case add = "add"
    case test = "test"
    case replace = "replace"
    case remove = "remove"
    case move = "move"
    case copy = "copy"
}

// MARK: - TraitInterfaceLanguage
public struct TraitInterfaceLanguage: Codable {
    public let interfaceLanguage: String

    public init(interfaceLanguage: String) {
        self.interfaceLanguage = interfaceLanguage
    }
}

// MARK: - RenderNodeVariant
public struct RenderNodeVariant: Codable {
    public let paths: [String]
    public let traits: [TraitInterfaceLanguage]

    public init(paths: [String], traits: [TraitInterfaceLanguage]) {
        self.paths = paths
        self.traits = traits
    }
}

// MARK: - StringAttribute
public struct StringAttribute: Codable {
    public let kind: StringAttributeKind
    public let title: String?
    public let value: String

    public init(kind: StringAttributeKind, title: String?, value: String) {
        self.kind = kind
        self.title = title
        self.value = value
    }
}

public enum StringAttributeKind: String, Codable {
    case kindDefault = "default"
    case minimum = "minimum"
    case minimumExclusive = "minimumExclusive"
    case maximum = "maximum"
    case maximumExclusive = "maximumExclusive"
    case minimumLength = "minimumLength"
    case maximumLength = "maximumLength"
}

// MARK: - ArrayAttribute
public struct ArrayAttribute: Codable {
    public let kind: ArrayAttributeKind
    public let title: String?
    public let values: [String]

    public init(kind: ArrayAttributeKind, title: String?, values: [String]) {
        self.kind = kind
        self.title = title
        self.values = values
    }
}

public enum ArrayAttributeKind: String, Codable {
    case allowedValues = "allowedValues"
}

// MARK: - TypesAttribute
public struct TypesAttribute: Codable {
    public let kind: TypesAttributeKind
    public let title: String?
    public let values: [[DeclarationToken]]

    public init(kind: TypesAttributeKind, title: String?, values: [[DeclarationToken]]) {
        self.kind = kind
        self.title = title
        self.values = values
    }
}

public enum TypesAttributeKind: String, Codable {
    case allowedTypes = "allowedTypes"
}

public typealias JSONPatch = [JSONPatchElement]
public typealias SymbolKind = String

// MARK: - Encode/decode helpers

public final class JSONNull: Codable, Hashable {

    public static func == (lhs: JSONNull, rhs: JSONNull) -> Bool {
        return true
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(0)
    }

    public init() {}

    public required init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if !container.decodeNil() {
            throw DecodingError.typeMismatch(JSONNull.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for JSONNull"))
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encodeNil()
    }
}

final class JSONCodingKey: CodingKey {
    let key: String

    required init?(intValue: Int) {
        return nil
    }

    required init?(stringValue: String) {
        key = stringValue
    }

    var intValue: Int? {
        return nil
    }

    var stringValue: String {
        return key
    }
}

public final class JSONAny: Codable {

    public let value: Any

    static func decodingError(forCodingPath codingPath: [CodingKey]) -> DecodingError {
        let context = DecodingError.Context(codingPath: codingPath, debugDescription: "Cannot decode JSONAny")
        return DecodingError.typeMismatch(JSONAny.self, context)
    }

    static func encodingError(forValue value: Any, codingPath: [CodingKey]) -> EncodingError {
        let context = EncodingError.Context(codingPath: codingPath, debugDescription: "Cannot encode JSONAny")
        return EncodingError.invalidValue(value, context)
    }

    static func decode(from container: SingleValueDecodingContainer) throws -> Any {
        if let value = try? container.decode(Bool.self) {
            return value
        }
        if let value = try? container.decode(Int64.self) {
            return value
        }
        if let value = try? container.decode(Double.self) {
            return value
        }
        if let value = try? container.decode(String.self) {
            return value
        }
        if container.decodeNil() {
            return JSONNull()
        }
        throw decodingError(forCodingPath: container.codingPath)
    }

    static func decode(from container: inout UnkeyedDecodingContainer) throws -> Any {
        if let value = try? container.decode(Bool.self) {
            return value
        }
        if let value = try? container.decode(Int64.self) {
            return value
        }
        if let value = try? container.decode(Double.self) {
            return value
        }
        if let value = try? container.decode(String.self) {
            return value
        }
        if let value = try? container.decodeNil() {
            if value {
                return JSONNull()
            }
        }
        if var container = try? container.nestedUnkeyedContainer() {
            return try decodeArray(from: &container)
        }
        if var container = try? container.nestedContainer(keyedBy: JSONCodingKey.self) {
            return try decodeDictionary(from: &container)
        }
        throw decodingError(forCodingPath: container.codingPath)
    }

    static func decode(from container: inout KeyedDecodingContainer<JSONCodingKey>, forKey key: JSONCodingKey) throws -> Any {
        if let value = try? container.decode(Bool.self, forKey: key) {
            return value
        }
        if let value = try? container.decode(Int64.self, forKey: key) {
            return value
        }
        if let value = try? container.decode(Double.self, forKey: key) {
            return value
        }
        if let value = try? container.decode(String.self, forKey: key) {
            return value
        }
        if let value = try? container.decodeNil(forKey: key) {
            if value {
                return JSONNull()
            }
        }
        if var container = try? container.nestedUnkeyedContainer(forKey: key) {
            return try decodeArray(from: &container)
        }
        if var container = try? container.nestedContainer(keyedBy: JSONCodingKey.self, forKey: key) {
            return try decodeDictionary(from: &container)
        }
        throw decodingError(forCodingPath: container.codingPath)
    }

    static func decodeArray(from container: inout UnkeyedDecodingContainer) throws -> [Any] {
        var arr: [Any] = []
        while !container.isAtEnd {
            let value = try decode(from: &container)
            arr.append(value)
        }
        return arr
    }

    static func decodeDictionary(from container: inout KeyedDecodingContainer<JSONCodingKey>) throws -> [String: Any] {
        var dict = [String: Any]()
        for key in container.allKeys {
            let value = try decode(from: &container, forKey: key)
            dict[key.stringValue] = value
        }
        return dict
    }

    static func encode(to container: inout UnkeyedEncodingContainer, array: [Any]) throws {
        for value in array {
            if let value = value as? Bool {
                try container.encode(value)
            } else if let value = value as? Int64 {
                try container.encode(value)
            } else if let value = value as? Double {
                try container.encode(value)
            } else if let value = value as? String {
                try container.encode(value)
            } else if value is JSONNull {
                try container.encodeNil()
            } else if let value = value as? [Any] {
                var container = container.nestedUnkeyedContainer()
                try encode(to: &container, array: value)
            } else if let value = value as? [String: Any] {
                var container = container.nestedContainer(keyedBy: JSONCodingKey.self)
                try encode(to: &container, dictionary: value)
            } else {
                throw encodingError(forValue: value, codingPath: container.codingPath)
            }
        }
    }

    static func encode(to container: inout KeyedEncodingContainer<JSONCodingKey>, dictionary: [String: Any]) throws {
        for (key, value) in dictionary {
            let key = JSONCodingKey(stringValue: key)!
            if let value = value as? Bool {
                try container.encode(value, forKey: key)
            } else if let value = value as? Int64 {
                try container.encode(value, forKey: key)
            } else if let value = value as? Double {
                try container.encode(value, forKey: key)
            } else if let value = value as? String {
                try container.encode(value, forKey: key)
            } else if value is JSONNull {
                try container.encodeNil(forKey: key)
            } else if let value = value as? [Any] {
                var container = container.nestedUnkeyedContainer(forKey: key)
                try encode(to: &container, array: value)
            } else if let value = value as? [String: Any] {
                var container = container.nestedContainer(keyedBy: JSONCodingKey.self, forKey: key)
                try encode(to: &container, dictionary: value)
            } else {
                throw encodingError(forValue: value, codingPath: container.codingPath)
            }
        }
    }

    static func encode(to container: inout SingleValueEncodingContainer, value: Any) throws {
        if let value = value as? Bool {
            try container.encode(value)
        } else if let value = value as? Int64 {
            try container.encode(value)
        } else if let value = value as? Double {
            try container.encode(value)
        } else if let value = value as? String {
            try container.encode(value)
        } else if value is JSONNull {
            try container.encodeNil()
        } else {
            throw encodingError(forValue: value, codingPath: container.codingPath)
        }
    }

    public required init(from decoder: Decoder) throws {
        if var arrayContainer = try? decoder.unkeyedContainer() {
            self.value = try JSONAny.decodeArray(from: &arrayContainer)
        } else if var container = try? decoder.container(keyedBy: JSONCodingKey.self) {
            self.value = try JSONAny.decodeDictionary(from: &container)
        } else {
            let container = try decoder.singleValueContainer()
            self.value = try JSONAny.decode(from: container)
        }
    }

    public func encode(to encoder: Encoder) throws {
        if let arr = self.value as? [Any] {
            var container = encoder.unkeyedContainer()
            try JSONAny.encode(to: &container, array: arr)
        } else if let dict = self.value as? [String: Any] {
            var container = encoder.container(keyedBy: JSONCodingKey.self)
            try JSONAny.encode(to: &container, dictionary: dict)
        } else {
            var container = encoder.singleValueContainer()
            try JSONAny.encode(to: &container, value: self.value)
        }
    }
}

// Generated by https://quicktype.io
